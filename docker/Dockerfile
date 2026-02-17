FROM rockylinux:8

RUN dnf -y update && \
    dnf -y install openssh-server systemd procps net-tools iproute python39 python39-pip && \
    dnf clean all

ENV container docker
STOPSIGNAL SIGRTMIN+3

RUN systemctl enable sshd
RUN useradd -m -s /bin/bash ansible && \
    echo "ansible:ansible" | chpasswd && \
    mkdir -p /home/ansible/.ssh && \
    chmod 700 /home/ansible/.ssh

RUN mkdir -p /root/.ssh && chmod 700 /root/.ssh
COPY id_rsa_test.pub /root/.ssh/authorized_keys
RUN chmod 600 /root/.ssh/authorized_keys

RUN echo "PermitRootLogin yes" >> /etc/ssh/sshd_config
RUN echo "root:root" | chpasswd

EXPOSE 22 1883 8883 9090 9234

CMD ["/usr/sbin/init"]
