// used to find the next address
// also used for branch jumps
module adder (
  input logic [31:0] a, // pc
  input logic [31:0] b, // either imm_exit or 4 bytes

  output logic [31:0] y // pc_next
);

  assign y = a + b;

endmodule
