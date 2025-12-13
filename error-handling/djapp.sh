#!/bin/bash


# Building Django App By Error Handling




code_clone(){
	echo " Cloning the Django app..."
	git clone https://github.com/LondheShubham153/django-notes-app
	cd "django-notes-app" 
}

install_req(){
	echo " Installing Requiremens ...."
	sudo apt-get update
	sudo apt-get install docker.io nginx -y
}

req_restart(){
	sudo chown $USER /var/run/docker.sock
	sudo systemctl enable docker
	sudo systemctl enable docker
	sudo systemctl restart docker
}

deploy(){
    echo "🚀 Building and Deploying..."
    docker build -t notes-app .

    # Cleaning up old containers
    docker stop notes-app-container 2>/dev/null || true
    docker rm notes-app-container 2>/dev/null || true

    # Run with the specific command to start the server
    docker run -d -p 8000:8000 --name notes-app-container notes-app:latest python manage.py runserver 0.0.0.0:8000

    echo "✅ Deployment Successful!"
}

if ! code_clone;
then echo " Already exist skiiping closnig step"
	cd django-notes-app
fi

if ! install_req;
then echo "Installation Failed !"
	exit 1
fi;

if ! req_restart; then 
	echo "System Main GadBad"
	exit 1
fi
deploy
