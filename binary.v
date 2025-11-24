// Implement binary state machine
module binary(
    input wire w,
    input wire clk,
    input wire reset,
    output wire z,
    output wire [2:0] state
);
    wire [2:0] Next;

    // Three DFFs hold the 3-bit binary state. Default = 0 -> start in A = 000
    dff bit0(
        .Default(1'b0),
        .D(Next[0]),
        .clk(clk),
        .reset(reset),
        .Q(state[0])
    );

    dff bit1(
        .Default(1'b0),
        .D(Next[1]),
        .clk(clk),
        .reset(reset),
        .Q(state[1])
    );

    dff bit2(
        .Default(1'b0),
        .D(Next[2]),
        .clk(clk),
        .reset(reset),
        .Q(state[2])
    );

    // State encoding: A = 000, B = 001, C = 010, D = 011, E = 100

    wire Astate = ~state[2] & ~state[1] & ~state[0];
    wire Bstate = ~state[2] & ~state[1] &  state[0];
    wire Cstate = ~state[2] &  state[1] & ~state[0];
    wire Dstate = ~state[2] &  state[1] &  state[0];
    wire Estate =  state[2] & ~state[1] & ~state[0];

    // Moore output: z = 1 in states C and E
    assign z = Cstate | Estate;

    // State table (symbolic) again for reference: A: w=0 -> B, w=1 -> D; B: w=0 -> C, w=1 -> D; C: w=0 -> C, w=1 -> D; D: w=0 -> B, w=1 -> E; E: w=0 -> B, w=1 -> E

    // Decide which symbolic state will be next
    wire NextIsB = (~w) & (Astate | Dstate | Estate);
    wire NextIsC = (~w) & (Bstate | Cstate);
    wire NextIsD = ( w) & (Astate | Bstate | Cstate);
    wire NextIsE = ( w) & (Dstate | Estate);
    // NextIsA is never used (we don't transition back to A)

    // Map next symbolic state to binary: B = 001, C = 010, D = 011, E = 100
    assign Next[0] = NextIsB | NextIsD; // bit0 is 1 in B and D
    assign Next[1] = NextIsC | NextIsD; // bit1 is 1 in C and D
    assign Next[2] = NextIsE; // bit2 is 1 only in E

endmodule