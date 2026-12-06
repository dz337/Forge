// Holds address of the current instruction
// Sends pc to Instruction Memory to fetch the 32-bit instruction
// Also sends pc to adders to calculate pc + 4 (normal) and pc + imm_ext (branch/jump)
// A MUX picks between pc + 4 and pc + imm_ext (using the ALU zero flag for branches) and sends it into pc_next

module pc (
  input logic clk, // clock
  input logic rst, // reset, when 1, it forces PC back to 0 so program restarts
  input logic en, // enable, when 1, allows PC to move to next instruction, else freezes and holds current address
  input logic [31:0] pc_next, // next address, either from MUX picking pc + 4 or pc + imm_ext

  output logic [31:0] pc_out // current address (goes to Instruction Memory and PC adders)
);

  // sequential, only updates on rising clock edge
  always_ff @(posedge clk) begin
    if (rst) begin // if reset is 1 on clock edge, reset pc to all 0s
      pc_out <= 32'b0;
    end else if (en) begin // if enable is 1 on clock edge, copy new address to pc
      pc_out <= pc_next;
    end
  end

endmodule
