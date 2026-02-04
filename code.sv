module question(
input logic clk,
input logic reset,
input logic in_valid,
output logic in_ready,
input logic [7:0]data,
output logic out_valid,
input logic out_ready,
output logic [7:0]out_data
);

logic full;
assign out_valid=full;
assign in_ready=!full || out_ready;

always_ff@(posedge clk,posedge reset)begin
if(reset)begin
full<=1'b0;
out_data<=8'h00;
end
else if(in_ready && in_valid)begin
out_data<=data;
full<=1'b1;
end
else if(out_ready&&full)
full<=1'b0;
end
endmodule
