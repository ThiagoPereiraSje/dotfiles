.SILENT:

install: install_deps i3_install i3_config install_apps

install_deps:
	sudo apt update

	# instalar dependências
	sudo apt install -y\
		polkitd lxpolkit udisks2 pkexec gvfs gvfs-backends x11-xserver-utils\
		pipewire wireplumber bluetooth libspa-0.2-bluetooth blueman\
		lxsession lxappearance lxrandr lxtask lxterminal pcmanfm\
		network-manager bash-completion htop lightdm papirus-icon-theme
	
	# ativar o gerenciador de rede
	sudo systemctl enable NetworkManager
	sudo systemctl start NetworkManager

	# remover dependências quebradas
	sudo apt autoremove -y

	# finalizar
	echo "Instalação das dependências concluída com sucesso!"


i3_install:
	sudo apt install -y\
		i3 i3blocks rofi picom feh jq maim slop
	
	# finalizar
	echo "Instalação do i3 concluída com sucesso!"


i3_config:
	# diretórios de configuração


install_apps:
	# brave
	sudo apt install -y curl
	sudo curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg
	sudo curl -fsSLo /etc/apt/sources.list.d/brave-browser-release.sources https://brave-browser-apt-release.s3.brave.com/brave-browser.sources
	sudo apt update
	sudo apt install -y brave-browser

	# code-server
	curl -fsSL https://code-server.dev/install.sh | sh

	# habilitar code-server
	# sudo systemctl enable --now code-server@$USER

	echo "Instalação das aplicações finalizada com sucesso!"


test:
	echo "configure debian minimal"