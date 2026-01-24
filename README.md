## 🚀 The "mb" Language
"mb" is a stack-based language where operations are performed on a global mutable stack. It follows a postfix-style logic similar to Forth or the JVM's bytecode.

### Supported Instructions
- **PUSH n**: Pushes the integer `n` onto the stack.
- **ADD**: Pops the top two values, adds them, and pushes the result.
- **SUB**: Pops `v2`, then `v1`, pushes `v1 - v2`.
- **MUL**: Pops the top two values, multiplies them, and pushes the result.
- **DIV**: Pops `v2`, then `v1`, pushes `v1 div v2`.
- **POP**: Removes the top element from the stack.

- NOTE: Will Add features like branching and loop in the near future.
