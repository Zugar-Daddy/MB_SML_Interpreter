fun main args =
    let
	exception InvalidInput
	exception MBSyntaxError
	exception FileNotMBError		      

	(*Mimicking stack based feel*)
	exception StackOverflowException
	exception StackUnderflowException
		      
	datatype operations = ADD | SUB | MUL | DIV | PUSH of int | POP

	val stack = ref []

	fun pushToStack x = let val old = !stack in stack := (x::old) end
	fun popFromStack () = case !stack of
			       [] => raise StackUnderflowException
			     | x::xs' => (stack := xs'; x)

	(*GETTING INSTRUCTIONS*)
	fun get_instructions name =
	    let val ins = (TextIO.openIn name) handle Io => raise InvalidInput
		val content = TextIO.inputAll ins
	    in		
		TextIO.closeIn ins;
		String.tokens (fn x => x = #"\n" orelse x = #"\r") content
	    end

	val instructions =
	    let (*Checking if file extension is .mb or not*)
		val extension = (hd (tl(String.tokens (fn x => x = #".") (hd args))))
				handle Empty => raise InvalidInput
	    in if extension = "mb" then get_instructions (hd args)
	       else raise FileNotMBError
	    end
			       
	fun evaluate tokens = case tokens of
				  ["ADD"] => ADD
				| ["SUB"] => SUB
				| ["MUL"] => MUL
				| ["DIV"] => DIV
				| ["POP"] => POP
				| ["PUSH", y] => (case Int.fromString y of
						      SOME v => PUSH v
						    | NONE => raise MBSyntaxError)
				| _ => raise MBSyntaxError
			
	fun execute [] = print("\nStack:\n" ^ (String.concatWith "\n||\n" (List.map Int.toString (!stack))) ^ "\n\nProgram Executed Successfully.\n\n")
	  | execute (l::ls) =
	    let val opType = evaluate (String.tokens (fn x => Char.isSpace x) l)
	    in (case opType of
		    ADD => let val v2 = popFromStack() val v1 = popFromStack()
			   in pushToStack(v1 + v2) end
		  | SUB => let val v2 = popFromStack() val v1 = popFromStack()
			   in pushToStack(v1 - v2) end
		  | MUL => let val v2 = popFromStack() val v1 = popFromStack()
			   in pushToStack(v1 * v2) end
		  | DIV => let val v2 = popFromStack() val v1 = popFromStack()
			   in pushToStack(v1 div v2) end
		  | PUSH X => pushToStack X
		  | POP => (popFromStack(); ()));
	       execute ls
	    end

    in
	execute instructions handle
	StackUnderflowException => print "\nError: Stack Underflow \n"
	| MBSyntaxError => print "\nError: Syntax Error\n"
	| FileNotMBError =>  print "\nError: File extension not .mb\n"
    end

val _ = main (CommandLine.arguments())
