// Implement one-hot state machine
module onehot(
    input wire w,
    input wire clk,
    input wire reset,
    output wire z,
    output wire Astate,
    output wire Bstate,
    output wire Cstate,
    output wire Dstate,
    output wire Estate
);
    // Next-state wires for each one-hot bit
    wire Anext;
    wire Bnext;
    wire Cnext;
    wire Dnext;
    wire Enext;

    // One DFF per state; start in A (A=1, others=0)
    dff Adff(
        .Default(1'b1), // A starts at 1
        .D(Anext),
        .clk(clk),
        .reset(reset),
        .Q(Astate)
    );

    dff Bdff(
        .Default(1'b0),
        .D(Bnext),
        .clk(clk),
        .reset(reset),
        .Q(Bstate)
    );

    dff Cdff(
        .Default(1'b0),
        .D(Cnext),
        .clk(clk),
        .reset(reset),
        .Q(Cstate)
    );

    dff Ddff(
        .Default(1'b0),
        .D(Dnext),
        .clk(clk),
        .reset(reset),
        .Q(Dstate)
    );

    dff Edff(
        .Default(1'b0),
        .D(Enext),
        .clk(clk),
        .reset(reset),
        .Q(Estate)
    );

    // Moore type: z = 1 in states C and E
    assign z = Cstate | Estate;

    // State table (symbolic): A: w=0 -> B, w=1 -> D; B: w=0 -> C, w=1 -> D; C: w=0 -> C, w=1 -> D; D: w=0 -> B, w=1 -> E; E: w=0 -> B, w=1 -> E

    // We never return to A
    assign Anext = 1'b0;

    // B next when w=0 and current state is A, D, or E
    assign Bnext = (~w & Astate) |
                   (~w & Dstate) |
                   (~w & Estate);

    // C next when w=0 and current state is B or C
    assign Cnext = (~w & Bstate) |
                   (~w & Cstate);

    // D next when w=1 and current state is A, B, or C
    assign Dnext = (w & Astate) |
                   (w & Bstate) |
                   (w & Cstate);

    // E next when w=1 and current state is D or E
    assign Enext = (w & Dstate) |
                   (w & Estate);

endmodule