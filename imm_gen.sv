// Pulls hardcoded numbers directly from the 32-bit instruction
// Looks at 32-bit instruction using opcode to find where value is
// makes it to full 32-bit number
// Different types, value is in different bit section

module imm_gen (
  input logic [31:0] instr, // Received from Instruction Memory
  output logic [31:0] imm_ext // Sign-extended immediate going to ALU or adder during branch
);

  logic [6:0] opcode; 
  assign opcode = instr[6:0];

  always_comb begin
    case (opcode)
      // I Type
      7'b0010011, 
      7'b0000011, 
      7'b1100111: begin
        imm_ext = {{20{instr[31]}}, instr[31:20]}; 
      end
      
      // S-Type
      7'b0100011: begin
        imm_ext = {{20{instr[31]}}, instr[31:25], instr[11:7]};
      end

      //B-Type
      7'b1100011: begin
        imm_ext = {{19{instr[31]}}, instr[31], instr[7], instr[30:25], instr[11:8], 1'b0};
      end

      //U-Type
      7'b0110111,
      7'b0010111: begin
        imm_ext = {instr[31:12], 12'b0};
      end

      // J-Type
      7'b1101111: begin
        imm_ext = {{11{instr[31]}}, instr[31], instr[19:12], instr[20], instr[30:21], 1'b0};
      end

      // Default R-Type
      default: begin
        imm_ext = 32'b0;
      end
    endcase
  end

endmodule
