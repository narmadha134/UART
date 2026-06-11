`timescale 1ns/1ps
module uart_tx(
input clk,
input rst_n,
input start,
input [7:0] data,
output reg rs232_tx,
output reg done
);
reg [7:0] r_data;
reg state;
reg [12:0] baud_cnt;
reg bit_flag;
reg [3:0] bit_cnt;
always @(posedge clk or negedge rst_n) begin
if (!rst_n) begin
state <= 1'b0;
done <= 1'b0;
end else if (start) begin
state <= 1'b1;



r_data <= data;
done <= 1'b0;
end else if (bit_cnt == 4'd9 && baud_cnt == 13'd30) begin
state <= 1'b0;
done <= 1'b1;
end
end
always @(posedge clk or negedge rst_n) begin
if (!rst_n) begin
baud_cnt <= 13'd0;
end else if (state) begin
if (baud_cnt == 13'd30) begin
baud_cnt <= 13'd0;
end else begin
baud_cnt <= baud_cnt + 1'b1;
end
end else begin
baud_cnt <= 13'd0;
end
end
always @(posedge clk or negedge rst_n) begin
if (!rst_n) begin
bit_flag <= 1'b0;
end else if (state && baud_cnt == 13'd30) begin
bit_flag <= 1'b1;
end else begin
bit_flag <= 1'b0;
end
end
always @(posedge clk or negedge rst_n) begin
if (!rst_n) begin
bit_cnt <= 4'd0;
end else if (state && bit_flag) begin

if (bit_cnt == 4'd9) begin
bit_cnt <= 4'd0;
end else begin
bit_cnt <= bit_cnt + 1'b1;
end
end else if (!state) begin
bit_cnt <= 4'd0;
end
end
always @(posedge clk or negedge rst_n) begin
if (!rst_n) begin



rs232_tx <= 1'b1; // Idle high
end else if (state && bit_flag) begin
case (bit_cnt)
4'd0: rs232_tx <= 1'b0; // Start bit
4'd1: rs232_tx <= r_data[0];
4'd2: rs232_tx <= r_data[1];
4'd3: rs232_tx <= r_data[2];
4'd4: rs232_tx <= r_data[3];
4'd5: rs232_tx <= r_data[4];
4'd6: rs232_tx <= r_data[5];
4'd7: rs232_tx <= r_data[6];
4'd8: rs232_tx <= r_data[7];
4'd9: rs232_tx <= 1'b1; // Stop bit
default: rs232_tx <= 1'b1;
endcase
end else begin
rs232_tx <= 1'b1; // Idle
end
end
endmodule
