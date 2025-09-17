# Docker Alpine Simple 

## 1.0 Configuration

## 2.0 Docker Commands

Useful commands for the running Container

### 2.1 Docker Attach: Accessing the alpine terminal

The following command connects host terminal to main process
- Main process defined as `command: /bin/sh`
- Enabled by `tty:true` - teletypewriter 
- Kept alive by `stdin_open:true` - keeps standard input open


```bash
	docker attach alpine-nano 
```

### 2.2 Docker Exec

```bash
	docker compose exec -it sh
```

### 2.3 Stop, Clear, and Remove

- Stop Container

```bash
	docker stop alpine-simple
```

- Remove Container

```bash
	docker rm alpine-simple
```

- Force Remove

```bash
	docker rm -f alpine-simple
```

- Remove all Images used by services

```bash
	docker compose down --volumes --rmi all
```

- Remove Orphans

```bash
	docker compose down --remove-orphans
```

- Force Recreate
```bash
	docker compose up -d --force-recreate
```
