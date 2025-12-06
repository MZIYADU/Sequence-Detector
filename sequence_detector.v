// dectecting sequence "0110"

// mealy machine the output depends on input as well as state

// overlapping ocuur in example "0110110"

module seq_dectector (x,clk,z,reset);

    input clk,x,reset;
    output reg z;

    parameter S0 = 0, S1 = 1, S2 = 2, S3 = 3;
    reg [0:1] PS, NS;

    always @(posedge clk or posedge reset)
    if (reset) PS <= S0;
    else PS <= NS;

    always @(PS,x)
    case(PS)
    S0 : begin
        z <= 0;
        NS <= x? S0 : S1;
    end
    S1 : begin
        z <= 0;
        NS <= x? S2 : S1;
    end
    S2 : begin
        z <= 0;
        NS <= x? S3 :S1;
    end
    S3 : begin
        z <= x? 0 : 1;
        NS <= x? S0 : S1;
    end
    endcase

endmodule