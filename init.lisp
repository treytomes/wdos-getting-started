(require 'proc)

; Clone the git repository into the destination folder, or a default folder if you don't provide one.
(define (git-clone url . dest-folder)
	(display
		(apply run-program
			(cons "git" (cons "clone" (cons url dest-folder)))
		)
	)
)

; Switch to the source for the given tag name.
(define (git-switch tag-name) (display (run-program "git" "switch" "--detach" tag-name)))

; Fetch the latest changes and tags from the given remote.
; If no remote is provided, use "origin".
(define (git-fetch . remote-name)
    (display
        (run-program "git" "fetch"
            (if (null? remote-name)
                "origin"
                (car remote-name)
            )
            "--tags"
        )
    )
)

; Show the current state of the repository.
(define (git-status)
    (display (run-program "git" "status"))
)

; Stage everything that's not committed yet.
(define (git-add)
	(display
		(run-program "git" "add" "-A")
	)
)

; Commit the staged work with a message.
(define (git-commit message)
	(display
		(run-program "git" "commit" "-m" message)
	)
)

; Create a new annotated tag.
(define (git-tag tag-name description)
	(display
		(run-program "git" "tag" "-a" tag-name "-m" description)
	)
)

; Push one or more references to a given remote.
(define (git-push-to remote . refs)
    (display
        (apply run-program
            (append (list "git" "push" "--atomic" remote) refs)
        )
    )
)

; Push one or more references to origin.
(define (git-push . refs)
    (apply git-push-to (cons "origin" refs))
)

; Get the name of the current barnch.
(define (git-current-branch?)
	(string-trim
		(run-program "git" "symbolic-ref" "--short" "HEAD")
	)
)

; Stage everything, commit, and push the current branch.
(define (git-publish message)
	(let ((branch (git-current-branch?)))
		(git-add)
		(git-commit message)
		(git-push branch)
	)
)

; Stage everything, commit, create an annotated tag,
; and publish both the branch and tag to origin.
(define (git-publish-tag tag-name description message)
	(let ((branch (git-current-branch?)))
	    (git-add)
	    (git-commit message)
	    (git-tag tag-name description)
	    (git-push
        	(string-append "refs/heads/" branch)
            (string-append "refs/tags/" tag-name)
	    )
	)
)

(require 'audio-synth)

(define (sound frequency duration)
    (let ((voice
        (audio-play-voice!
            (audio-synthesize
                (list (cons 'frequency frequency))
                8000
                duration
                42
            )
            0.2
        )))
        (let wait ()
            (when (eq? (audio-voice-state voice) 'playing)
                (wait-frame)
                (wait)
            )
        )
    )
)

(display "Hello from my very own virtual computer!\n")

