.SILENT:

install: install_deps i3_install i3_config install_apps

install_deps:
	sudo apt -qqq -o Dpkg::Progress-Fancy=1 update

	# instalar dependências
	sudo apt -qqq -o Dpkg::Progress-Fancy=1 install -y --no-install-recommends --no-install-suggests\
		polkitd lxpolkit udisks2 pkexec gvfs gvfs-backends x11-xserver-utils\
		pipewire wireplumber bluetooth libspa-0.2-bluetooth blueman\
		lxsession lxappearance lxrandr lxtask lxterminal pcmanfm\
		network-manager bash-completion htop lightdm papirus-icon-theme
	
	# ativar o gerenciador de rede
	sudo systemctl enable NetworkManager
	sudo systemctl start NetworkManager

	# remover dependências quebradas
	sudo apt autoremove -y

	# configurar o lxsession
	sudo cp -f i3/lxsession/start-lxsession.sh /usr/local/bin/start-lxsession
	sudo cp -f i3/lxsession/lxsession.desktop /usr/share/xsessions/lxsession.desktop

	# permissões de execução do arquivo
	sudo chmod +x /usr/local/bin/start-lxsession
	sudo chmod +x /usr/share/xsessions/lxsession.desktop

	# finalizar
	echo "Instalação das dependências concluída com sucesso!"


i3_install:
	sudo apt -qqq -o Dpkg::Progress-Fancy=1 install -y --no-install-recommends --no-install-suggests\
		i3 i3blocks rofi picom feh jq maim slop
	
	# finalizar
	echo "Instalação do i3 concluída com sucesso!"


i3_config:
	# diretórios de configuração
	mkdir -p ~/.config/i3
	mkdir -p ~/.config/i3blocks
	mkdir -p ~/.config/rofi
	mkdir -p ~/.config/lxsession/LXDE

	# diretórios de assets
	mkdir -p ~/.local/bin
	mkdir -p ~/.local/share/fonts
	mkdir -p ~/.local/share/applications
	mkdir -p ~/.local/wallpapers
	mkdir -p ~/.themes

	# copiar as configurações
	cp -f i3/config.conf ~/.config/i3/config
	cp -f i3/i3blocks/config.conf ~/.config/i3blocks/config
	cp -f i3/rofi/config.conf ~/.config/rofi/config.rasi
	cp -f i3/lxsession/lxsession.conf ~/.config/lxsession/LXDE/desktop.conf

	# copiar arquivos de script
	cp -f i3/i3blocks/i3datetime.py ~/.local/bin/i3datetime.py
	cp -f i3/i3blocks/scratchpad.sh ~/.local/bin/scratchpad
	cp -f i3/i3blocks/i3cpu.py ~/.local/bin/i3cpu.py
	cp -f i3/i3blocks/i3mem.py ~/.local/bin/i3mem.py
	cp -f i3/i3blocks/i3vol.py ~/.local/bin/i3vol.py
	cp -f i3/i3blocks/i3mic.py ~/.local/bin/i3mic.py

	# permissão para arquivos de script
	chmod +x ~/.local/bin/i3datetime.py
	chmod +x ~/.local/bin/scratchpad
	chmod +x ~/.local/bin/i3cpu.py
	chmod +x ~/.local/bin/i3mem.py
	chmod +x ~/.local/bin/i3vol.py
	chmod +x ~/.local/bin/i3mic.py

	# copiar os assets
	cp -f fonts/*.ttf ~/.local/share/fonts
	cp -f wallpapers/* ~/.local/wallpapers
	cp -f -r themes/* ~/.themes


install_apps:
	# brave
	sudo apt -qqq -o Dpkg::Progress-Fancy=1 install -y curl
	sudo curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg
	sudo curl -fsSLo /etc/apt/sources.list.d/brave-browser-release.sources https://brave-browser-apt-release.s3.brave.com/brave-browser.sources
	sudo apt -qqq -o Dpkg::Progress-Fancy=1 update
	sudo apt -qqq -o Dpkg::Progress-Fancy=1 install -y brave-browser

	# code-server
	curl -fsSL https://code-server.dev/install.sh | sh

	# habilitar code-server
	# sudo systemctl enable --now code-server@$USER

	echo "Instalação das aplicações finalizada com sucesso!"


test:
	echo "configure debian minimal"