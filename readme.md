# Arquivos de configuração

## Como executar um script em outro diretório

```bash
make -f sway/debian-minimal.sh test
make -f sway/debian-minimal.sh install
make -f sway/debian-minimal.sh sway_config
```

## Comandos úteis

```bash
# Para alterar o layout do teclado
setxkbmap br

# Para listar os dipositivos de bloco do sistema
lsblk

# Para montar um hd
sudo mount /dev/sdb1 /mnt/meu_hd

# Para desmontar
sudo umount /mnt/meu_hd

# Dispositivos de áudio disponíveis
wpctl status

# Escolher saída de audio ou microfone padrão
wpctl set-default 48

# Para descobrir a classe de alguma janela
xprop | grep WM_CLASS

# Para aplicar temas no terminal kitty
kitty +kitten themes

# Para gerenciar conexões pelo terminal

# Opção 1
nmtui

# Opção 2
nmcli device status
nmcli connection show
nmcli device wifi list

# Instalar o code-server
curl -fsSL https://code-server.dev/install.sh | sh

# habilitar code-server
# sudo systemctl enable --now code-server@$USER

# Exportar aplicação no distrobox
distrobox-export --app gimp
distrobox-export --app gimp --export-label "Devbox"

# Configurar o Podman para executar dentro do Distrobox
mkdir -p ~/.local/bin
nano ~/.local/bin/podman

# Cole o conteúdo no arquivo

#!/bin/sh
exec /usr/bin/distrobox-host-exec podman "$@"

# Torne o arquivo executável
chmod +x ~/.local/bin/podman

# Adicionar ao .bashrc para tornar permanente
export PATH="$HOME/.local/bin:$PATH"

# Reinicie a máquina virtual e teste o executável
which podman
podman --version
podman ps
```

## Configurar o code-server

Criar o arquivo '~/.local/bin/start-code-server' com o conteúdo:

```bash
#!/bin/bash

nohup code-server > ~/.code-server.log 2>&1 &
```

Criar o arquivo '~/.local/bin/stop-code-server' com o conteúdo:

```bash
#!/bin/bash

pkill -f code-server
```

## Conectar um dispositivo Bluetooth

```bash
# Entrar no cli
bluetoothctl

# Procurar o dispositivo
power on
agent on
default-agent
scan on

# Parear o dispositivo
pair XX:XX:XX:XX:XX
connect XX:XX:XX:XX:XX
trust XX:XX:XX:XX:XX
```
