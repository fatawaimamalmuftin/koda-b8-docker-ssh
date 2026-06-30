# membuat bikin custom images untuk ssh server base ubuntu 
-sudah ada public key didalam images 
-ssh daemon menjadi entrypoint container 
-ada user dengan nama sendiri 
-setting password untuk user sendiri

```sh
docker run --network host ssh-server:latest
```ssh -p 8088 user@localhost

```sh
docker run ssh-server:latest
```ssh -p 8088 user@ip-bridge