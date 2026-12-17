module dob_detector (
    input  wire clk,
    input  wire rst,
    input  wire din,
    output wire detected
);

    localparam [3:0] S0 = 4'd0,
                     S1 = 4'd1,
                     S2 = 4'd2,
                     S3 = 4'd3,
                     S4 = 4'd4,
                     S5 = 4'd5,
                     S6 = 4'd6,
                     S7 = 4'd7,
                     S8 = 4'd8,
                     S9 = 4'd9;

    reg [3:0] state, next_state;

    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= S0;
        else
            state <= next_state;
    end

    always @(*) begin
        case (state)
            S0:      next_state = din ? S0 : S1;
            S1:      next_state = din ? S2 : S1;
            S2:      next_state = din ? S3 : S1;
            S3:      next_state = din ? S4 : S1;
            S4:      next_state = din ? S5 : S1;
            S5:      next_state = din ? S6 : S1;
            S6:      next_state = din ? S7 : S1;
            S7:      next_state = din ? S8 : S1;
            S8:      next_state = din ? S0 : S9;
            S9:      next_state = din ? S2 : S1;
            default: next_state = S0;
        endcase
    end

    assign detected = (state == S9);

endmodule
