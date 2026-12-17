`timescale 1ns/1ps

module tb_dob_detector;

    reg clk = 0;
    reg rst = 1;
    reg din = 0;
    wire detected;

    reg [8:0] history = 9'h1FF;
    integer i, errors = 0, hits = 0;

    dob_detector dut (.clk(clk), .rst(rst), .din(din), .detected(detected));

    always #5 clk = ~clk;

    task send(input b);
        begin
            @(negedge clk);
            din = b;
            @(posedge clk);
            #1;
            history = {history[7:0], b};
            if (detected !== (history == 9'b0111_11110))
                errors = errors + 1;
            if (detected)
                hits = hits + 1;
        end
    endtask

    task send_pattern(input [8:0] p);
        integer k;
        begin
            for (k = 8; k >= 0; k = k - 1)
                send(p[k]);
        end
    endtask

    initial begin
        $dumpfile("dob_detector.vcd");
        $dumpvars(0, tb_dob_detector);

        repeat (2) @(negedge clk);
        rst = 0;

        send_pattern(9'b0111_11110);
        for (i = 7; i >= 0; i = i - 1)
            send(i == 0 ? 1'b0 : 1'b1);

        for (i = 0; i < 5000; i = i + 1) begin
            if ($urandom % 50 == 0)
                send_pattern(9'b0111_11110);
            else
                send($urandom % 2);
        end

        $display("Detections = %0d, Errors = %0d", hits, errors);
        $finish;
    end

endmodule
