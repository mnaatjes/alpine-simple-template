# Dockerfile for alpine-simple
FROM alpine:latest

# Declare Arguments with defaults
ARG ADD_NANO=true
ARG ADD_SQLITE=true
ARG ADD_PY=true

# Declare Environment Variables with defaults
ENV FLASK_PORT=5000

# Update Image
RUN apk update && \
	## Install Nano
	if [ "${ADD_NANO}" = "true" ]; then \
		apk add --no-cache nano nano-syntax && \
		echo "include /usr/share/nano/*.nanorc" > /root/.nanorc && \
		echo "include /usr/share/nano/extra/*nanorc" >> /root/.nanorc; \
	fi && \

	## Install SQLite
	if [ "$ADD_SQLITE" = "true" ];then \
		apk add --no-cache sqlite; \
	fi && \

	# Install Python
	if [ "$ADD_PY" = "true" ]; then \
		apk add --no-cache python3 py3-pip; \
	fi && \

	# Clean up the apk cache to keep image size down
	rm -rf /var/cache/apk/*

# Set Working Directory for Python
# Copy Dependencies from requirements.txt
WORKDIR /app
COPY requirements.txt .

# Install Python Dependencies
RUN 	if [ "$ADD_PY" = "true" ]; then \
		pip3 install --break-system-packages -r requirements.txt; \
	fi

# Copy entrypoint.sh script to /bin of container
# Copy Application code from root host dir to working dir
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
COPY app/ .

# Expose Port for Flask App
EXPOSE $FLASK_PORT

# Set entrypoint
ENTRYPOINT ["entrypoint.sh"]

# Command: Run shell as main process
CMD ["/bin/sh"]
