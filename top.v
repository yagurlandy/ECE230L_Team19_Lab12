module top(
    input sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);

    // Hook up binary and one-hot state machines
    wire w = sw;
    wire clk = btnC;
    wire reset = btnU;

    // One-hot FSM
    wire z_onehot;
    wire Astate, Bstate, Cstate, Dstate, Estate;

    onehot u_onehot(
        .w(w),
        .clk(clk),
        .reset(reset),
        .z(z_onehot),
        .Astate(Astate),
        .Bstate(Bstate),
        .Cstate(Cstate),
        .Dstate(Dstate),
        .Estate(Estate)
    );

    // Binary FSM
    wire z_binary;
    wire [2:0] bin_state;

    binary u_binary(
        .w(w),
        .clk(clk),
        .reset(reset),
        .z(z_binary),
        .state(bin_state)
    );

    // LED mapping
    assign led[0] = z_onehot;
    assign led[1] = z_binary;
    
    // one-hot state bits
    assign led[2] = Astate;
    assign led[3] = Bstate;
    assign led[4] = Cstate;
    assign led[5] = Dstate;
    assign led[6] = Estate;

    // binary state (MSB at led[9])
    assign led[9:7] = bin_state;

endmodule