FROM ubuntu:24.04

RUN apt update && \
    apt install -y openssh-server sudo && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir /var/run/sshd

RUN useradd -m -s /bin/bash muftin

RUN echo 'muftin:1234' | chpasswd

RUN usermod -aG sudo muftin

RUN mkdir -p /home/muftin/.ssh

COPY auth_keys /home/muftin/.ssh/authorized_keys

RUN chown -R muftin:muftin /home/muftin/.ssh && \
    chmod 700 /home/muftin/.ssh && \
    chmod 600 /home/muftin/.ssh/authorized_keys

RUN sed -i 's/#Port 22/Port 8088/' /etc/ssh/sshd_config

RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config

EXPOSE 8088

ENTRYPOINT ["/usr/sbin/sshd", "-D", "-e"]