```mermaid
graph TB

%% Local -> Host
subgraph LocalMachine[Local Machine]
  Ansible[Ansible]
end
Ansible --> HostServer

%% Host (subgraphs arranged as a ROW)
subgraph HostServer[Host Server]
  direction LR

  %% Left: containers stacked vertically
  subgraph DockerCompose[Docker Compose Stack]
    direction TB
    Caddy["Caddy container"]
    Django["Django container (Gunicorn)"]
    Celery["Celery container"]
    RabbitMQ["RabbitMQ container"]

    %% Networking inside the stack
    Caddy --> Django
    Django -->|enqueue tasks| RabbitMQ
    Celery -->|consume tasks| RabbitMQ
  end

  %% Right: filesystem laid out LR (columns)
  subgraph HostFilesystem[Host Filesystem]
    direction LR
    Certificates[Certificates]
    Database[Database]
    Code["Python App Code"]
  end

  %% Horizontal mounts (left stack -> right filesystem)
  Caddy --> Certificates
  Django --> Database
  Celery --> Code
end


```


```mermaid


```

Create a python venv, activate it & install the requirements (I used uv for this):
`uv init`  
` uv add django gunicorn celery python-dotenv`   
`uuv export --format requirements-txt -o requirements.txt`  
(You can prefix all the following commands with `uv run --with-requirements requirements.txt`, especially as after the intial setup everything else can be done inside a docker container)
Create a Django project: `django-admin startproject projectname`
Create a Django app within the project: `python manage.py startapp appname`
Add details to your apps settings.py file, especially adding your domain name to ALLOWED_HOSTS, add any passwords or API keys to .env file (example included, ensure this is removed from any git repo!)
Setup db.sqlite3 as the database, create your models, views, templates and application logic.
Collect static files into a your django project folder: `python manage.py collectstatic`
Make migrations to apply your models to the database `python manage.py makemigrations`
Optionally you can create a superuser to login to your admin backend: `python manage.py createsuperuser`
Start the Django development server to check the project works locally: `python manage.py runserver`