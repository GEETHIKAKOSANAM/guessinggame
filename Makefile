README.md:
	echo # Guessing Game Project > README.md
	echo. >> README.md
	echo ## Date and Time >> README.md
	cmd /c "echo %DATE% %TIME%" >> README.md
	echo. >> README.md
	echo ## Number of lines in guessinggame.sh >> README.md
	for /f "tokens=2 delims=:" %%i in ('find /c /v "" guessinggame.sh') do echo %%i >> README.md