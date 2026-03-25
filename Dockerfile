#pull a base image which will give all required tools and libraries
FROM eclipse-temurin:17-jdk

#create a folder where the app code will be stored
WORKDIR /app

#copy the source code from your HOST machine to container
COPY . .

#compile the application code 
RUN javac src/Main.java

#run the application
CMD ["java","-cp","src","Main"]
