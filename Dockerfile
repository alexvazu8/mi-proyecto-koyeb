FROM kalilinux/kali-rolling

# Instalar SSH y herramientas
RUN apt-get update && \
    apt-get install -y openssh-server sudo net-tools iputils-ping vim && \
    rm -rf /var/lib/apt/lists/*

# Crear usuario hacker
RUN useradd -m -s /bin/bash hacker && \
    echo "hacker:password123" | chpasswd && \
    echo "hacker ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Configurar root
RUN echo "root:toor" | chpasswd

# Configurar SSH - CON TODAS LAS OPCIONES
RUN mkdir -p /var/run/sshd && \
    echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config && \
    echo 'PasswordAuthentication yes' >> /etc/ssh/sshd_config && \
    echo 'PubkeyAuthentication yes' >> /etc/ssh/sshd_config && \
    echo 'PermitEmptyPasswords no' >> /etc/ssh/sshd_config && \
    echo 'UsePAM yes' >> /etc/ssh/sshd_config

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]