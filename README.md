# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Ibuki Hasegawa & Andy Lopez-Martinez

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Summary
In this lab, we implemented the same state machine using two different encoding methods: One-Hot and Binary. This allowed us to compare how each encoding affects the hardware design and the resulting logic. In the One-Hot design, each state has its own flip-flop, which makes the next-state logic simple and easy to read, but uses more flip-flops overall. In the Binary design, the states are represented with the minimum number of bits, which saves resources but requires more decoding and more complicated next-state equations. By implementing both approaches in Verilog and testing them on the FPGA, we were able to clearly see how the choice of encoding affects complexity, resource usage, and how the circuit behaves.

## Lab Questions

### Compare and contrast One Hot and Binary encodings
One-Hot encoding uses one flip-flop per state, and only one of those flip-flops is active at a time. This makes the logic very straightforward and usually easier to follow. Binary encoding uses the smallest number of flip-flops possible by representing the states as binary numbers. This approach is more compact and efficient, but the next-state logic and output logic usually become more involved since everything has to be encoded and decoded. The trade-off is simplicity (One-Hot) versus hardware efficiency (Binary).

### Which method did your team find easier, and why?
We found Binary encoding easier to work with. Representing all five states with only three bits made the design feel more organized and easier to keep track of, especially once the next-state equations were written out. Even though the Binary version required more logic compared to the One-Hot version, it was still simpler overall because we didn’t have to manage five separate flip-flops or trace five independent state signals.

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
One-Hot is useful when the number of states is small and when having simple, fast next-state logic is more important than the number of flip-flops being used. It is especially common on FPGAs where flip-flops are abundant. Binary encoding is better when the number of states is large or when conserving flip-flops matters more than simplifying the logic. In general, One-Hot trades hardware efficiency for simplicity, while Binary trades simplicity for efficiency.
