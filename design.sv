// Code your design here
module usr(
    input clk, rst, s_in, load, shift,
    input [3:0] p_in,
    input [1:0] mode,
    output reg s_out,
    output [3:0] p_out
);

reg [3:0] temp;

always @(posedge clk or posedge rst) begin
    if(rst) begin
        temp <= 4'b0000;
        s_out <= 1'b0;
    end
    else begin
        case(mode)

            // SISO
            2'b00: begin
                if(shift) begin
                    s_out <= temp[0];        // serial output
                    temp <= {s_in,temp[3:1]};
                end
            end

            // SIPO
            2'b01: begin
                if(shift)
                    temp <= {s_in,temp[3:1]};
            end

            // PISO
            2'b10: begin
                if(load)
                    temp <= p_in;
                else if(shift) begin
                    s_out <= temp[0];
                    temp <= {1'b0,temp[3:1]};
                end
            end

            // PIPO
            2'b11: begin
                if(load)
                    temp <= p_in;
            end

        endcase
    end
end

assign p_out = temp;

endmodule