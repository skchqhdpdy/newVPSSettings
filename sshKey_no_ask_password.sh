echo "%sudo ALL=(ALL:ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/99-sudo-nopasswd
sudo chmod 440 /etc/sudoers.d/99-sudo-nopasswd && sudo visudo -c