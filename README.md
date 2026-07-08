# Installation Instructions
A fork of the OpenSID repo for **\*The Project\***.

Follow these steps to get the application up and running on your local machine using Docker.

## 1. Clone the Repository
First, clone the repository to your local machine and navigate into the project directory:

```bash
git clone <repository-url>
cd <project-directory>
```

## 2. Rename the ```.htaccess``` File
Locate the file named ```RENAME.htaccess.txt``` in the project root and rename it to ```.htaccess```.

You can do this via your file manager or by running the following command in your terminal:

```bash
mv RENAME.htaccess.txt .htaccess
```
## 3. Configure Docker Compose Credentials
Open the ```docker-compose.yml``` file in your preferred text editor. Review the environment variables and update the database credentials (username, password, database name, etc.) to your desired secure values.

Note: Make sure to save the credentials you set, as you will need them for the installation wizard.

## 4. Start the Docker Containers
Run the following command to build and start the application and database containers in detached mode:

```bash
docker compose up -d
```

## 5. Access the Web Application
Open your web browser and navigate to the following address to launch the installation wizard:

http://localhost:8080

## 6. Configure the Database in the Installation Wizard
Follow the on-screen prompts for the installation wizard. When you reach the Database Setup section, enter the following details:

- **Database Hostname:** ```db``` (This is the service name defined in your docker-compose file)
- **Database Username:** (Enter the username you configured in Step 3)
- **Database Password:** (Enter the password you configured in Step 3)
- **Database Name:** (Enter the database name you configured in Step 3)

Complete the wizard to finish the installation!
