
.PHONY: all

all:
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "## Project Information" >> README.md
	@echo "" >> README.md
	@echo "Project: Guessing Game" >> README.md
	@echo "Date and time: $$(date '+%Y-%m-%d %H:%M:%S')" >> README.md
	@echo "Lines of code: $$(wc -l < guessinggame.sh)" >> README.md
	@echo "README.md generated successfully!"
