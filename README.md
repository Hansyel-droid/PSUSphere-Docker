# PSUSphere — Docker Setup

A Student Organization Management System built with Django.

## Running the Project (For Developers)

### 1. Clone the repository
```
git clone https://github.com/YOUR_USERNAME/PSUSphere-Docker.git
cd PSUSphere-Docker
```

### 2. Build and run
```
docker-compose up --build
```

### 3. Open the app
Visit: http://localhost:8000

### 4. Create a superuser (first time only)
```
docker-compose exec web python projectsite/manage.py createsuperuser
```

## Running the Project (For Clients / Other Machines)

### 1. Install Docker Desktop from docker.com

### 2. Use the for_client/docker-compose.yml file
```
docker-compose up -d
```

### 3. Open the app
Visit: http://localhost:8000
