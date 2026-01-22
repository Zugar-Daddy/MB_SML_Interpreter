fun main args =
    let exception InvalidInput
	exception MBSyntaxError

		      (*Mimicking stack based feel*)
	exception StackOverflowException
		      

	datatype types = Whole of int
		       | Tuple of types list
		       | Bool of bool

	datatype operations = Add of int * int
			    | Subtract of int * int
			    | Multiply of int * int
			    | Div of int * int
					 
	val args = CommandLine.arguments()

	(*GETTING INSTRUCTIONS*)
	fun get_instructions name =
	    let val ins = TextIO.openIn name
		val content = TextIO.inputAll ins
	    in
		TextIO.closeIn ins;
		String.tokens (fn x => x = #"\n") content
	    end

	val instructions = case args of [] => raise InvalidInput
				      | _ => get_instructions (hd args)

	fun evaluate s =
	    let
		val tokens = String.tokens (fn x => x = #" ") s
		fun eval_num (x::y::[]) = (valOf(Int.fromString(x)), valOf(Int.fromString(y)))
		  | eval_num _ = raise MBSyntaxError
	    in
		case tokens of x::xs' => (case x of "Add" => Add (eval_num xs')
						 | "Subtract" => Subtract (eval_num xs')
						 | "Multiply" => Multiply (eval_num xs')
						 | "Div" => Div (eval_num xs')
						 | _ => raise MBSyntaxError)
			    | _ => raise MBSyntaxError
	    end

	fun execute ins = let fun helper x = case evaluate x of
						 Add (a, b) => a+b
					       | Subtract (a, b) => b-a
					       | Multiply (a, b) => a*b
					       | Div (a, b) => (a div b)
			  in
			      case ins of [] => print("Program Executed Successfully\n\n\n\n")
					| x::xs' => (print(Int.toString(helper x) ^ "\n"); execute xs')
			  end


    in
	execute instructions
    end  

val _ = main (CommandLine.arguments())
	     
