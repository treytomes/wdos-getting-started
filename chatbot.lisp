; This is the name of your chatbot!
(define bot-name "Lispbot")

; Format your chatbot's response.
(define (say message)
    (display bot-name)
    (display ": ")
    (display message)
    (display "\n")
)

; Give the user a chance to speak.
(define (ask)
    (display "User: ")
    (read-line) ; The last item in a block will be returned, in this case the line read from the keyboard!
)

; The fun part where your chatbot gets to decide what to say!
(define (respond message)
    (if (= (string-length message) 0)
        "Bye!"

        (let ((lowered-message (string-downcase message)))
            (if (string-search lowered-message (string-downcase bot-name))
                "That's my name, don't wear it out!"
                (if (string-search lowered-message "morning")
                    "It truly is a good morning though isn't it?"
                    (if (string-search lowered-message "evening")
                        "I know I've had a nice day."
                        "I truly have no idea what you're talking about."
                    )
                )
            )
        )
    )
)

; Start the loop with a friendly greeting!
(define (repl bot-message)
    (say bot-message)
    (if (not (string-search bot-message "Bye!"))
        (repl (respond (ask)))
    )
)

(repl "Hey there!")