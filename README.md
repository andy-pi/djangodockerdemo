```mermaid
graph BT

subgraph LocalMachine[Local Machine]
    Ansible
end

subgraph HostServer[Host Server]
    
    subgraph HostFilesystem[Host Filesystem]
        Code["Python App  Code"];
        Certificates
        Database
    end
    
    subgraph RabbitMQContainer["RabbitMQ container"]
        RabbitMQ
    end 
    
    subgraph DjangoContainer["Django container"]
        D["Django & Gunicorn"] --> Code["Python App  Code"] 
        D["Django & Gunicorn"] --> Database
    end

    subgraph CeleryContainer["Celery container"]
        Celery --> Code["Python App  Code"]
    end 

    subgraph CaddyContainer["Caddy container"]
        Caddy --> Certificates
    end 

end

Ansible --> HostServer


```

