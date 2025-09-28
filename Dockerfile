# Use a Linux base image with micromamba
FROM mambaorg/micromamba:latest

# Set environment variables
ENV CONTENT_DIR=content
ENV OUTPUT_DIR=_output/dist
ENV TEMPLATE=with_msal
# this is used to create the virtual environment...
ENV ENV_FILE=build-environment.yml 
# this is
ENV JUPYTERLITE_ENV_FILE=environment.yml 
ENV ENV_NAME=jupyterlite 

# Create directories
WORKDIR /app
RUN mkdir -p ${CONTENT_DIR} ${OUTPUT_DIR}

# Copy environment file
COPY ${ENV_FILE} .

COPY ${JUPYTERLITE_ENV_FILE} .


# Setup environment
RUN micromamba create -n ${ENV_NAME} -f ${ENV_FILE}

# Copy content
COPY ${CONTENT_DIR}/ ${CONTENT_DIR}/

# RUN micromamba run -n ${ENV_NAME} voici build --contents ${CONTENT_DIR} --output-dir _output --apps lab voici
RUN micromamba run -n ${ENV_NAME} voici build --contents ${CONTENT_DIR} --output-dir _output --apps lab 

EXPOSE 8000
CMD python -m http.server 8000 --directory /app/_output
