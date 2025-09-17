#!/bin/sh

# Exit immediately if a command exists with a non-zero status
set -e

# Check for $ADD_PY argument
if [ "${ADD_PY//\"}" = true ]; then
	# Run Python Application
	exec python3 app.py
else
	# Run default command from Dockerfile
	# e.g. CMD ["/bin/sh"]
	exec "$@"
fi
