(*going stack based*)

fun main args =
    let
	exception InvalidInput
	exception MBSyntaxError
	exception FileNotMBError		      

	(*Mimicking stack based feel*)
	exception StackOverflowException
	exception StackUnderflowException
		      
	type Variable = (string * int)


	datatype operations = ADD | SUB | MUL | DIV | PUSH of int | POP

	val stack = ref [0]

	fun pushToStack x = let val old = !stack in stack := (x::old) end
	val popFromStack = let val old = !stack in (stack := (tl old); hd old) end

	(*GETTING INSTRUCTIONS*)
	fun get_instructions name =
	    let val ins = TextIO.openIn name
		val content = TextIO.inputAll ins
	    in		
		TextIO.closeIn ins;
		String.tokens (fn x => x = #"\n") content
	    end

	val instructions = case args of [] => raise InvalidInput(*
				      | _ =>  ADD FUNCTIONALITY FOR MAKING SURE THAT IT ONLY READS .MB FILES


if #2(String.tokens (fn x => x = #".") args) = "mb"
					     then get_instructions (hd args) else raise FileNotMBError*)
					   | _ => get_instructions (hd args) 


	fun evaluate (x::[]) = (case x of "ADD" => ADD
				 | "SUB" => SUB
				 | "MUL" => MUL
				 | "DIV" => DIV
				 | "POP" => POP
				 | _ => raise MBSyntaxError)
	  | evaluate (x::y::[]) = (case x of "PUSH" => PUSH (valOf(Int.fromString y))
					   | _ => raise MBSyntaxError)
	  | evaluate _ = raise MBSyntaxError
					       
				   (* THIS FUNCTION IS BROKEN, FIX IT
	fun execute x::xs =
	    let fun helper ins = if null (tl !stack) then raise StackUnderflowException
			       else case evaluate x of ADD => pushToStack(popFromStack + popFromStack)
						     | SUB => pushToStack(popFromStack - popFromStack)
						     | MUL => pushToStack(popFromStack * popFromStack)
						     | DIV => pushToStack(popFromStack div popFromStack)
						     | PUSH X => pushToStack X
						     | POP => (popFromStack; unit)
	    in
		(helper x; execute xs)
	    end*)

    in
	print ("Hello")
    end

	(*checking if file extension is .mb or not :)*)
val _ = main (CommandLine.arguments())
	     
		     
