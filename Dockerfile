# Use an official Python runtime as the base
FROM python:3.10-slim

# Set the working directory inside the container
WORKDIR /app

# Install the required libraries for your model
RUN pip install pandas lightgbm scikit-learn

# Copy everything from your local folder into the container
COPY . /app

# Tell Docker to run your script when the container starts
CMD ["python", "mymodelfile.py"]