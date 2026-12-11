# Fedora

Instalação automatizada do meu Fedora Workstation. O workflow `.github/workflows/build-iso.yml` é rodado manualmente (Actions → Build ISO → Run workflow), baixa o Fedora Everything estável mais recente, embute o `Files/ks.cfg` com `mkksiso` e publica a ISO em [Releases](https://github.com/willramires/Fedora/releases/latest/download/Fedora-willramires-x86_64.iso). O kickstart instala o sistema e cria um serviço que, no primeiro boot, roda `ansible-pull` deste repo (`playbook.yml` → `Tasks/`), espera o akmod da NVIDIA compilar e reinicia. O usuário `willramires` é criado com uma senha temporária só para o Anaconda não travar (sem senha ele considera a conta bloqueada e para na tela de Root Account), e o `%post` a troca por senha vazia e expirada (`passwd -d` + `passwd -e`): a senha é definida no primeiro login, assim nenhum segredo fica no repo nem na ISO pública. Isso não é falha de segurança, não "corrija". O `Tasks/1-Hardware.yml` é específico desta máquina (notebook com a tela interna desligada, monitor AOC 27G2G4 em HDMI-1 a 144 Hz, GPU NVIDIA) e precisa ser revisto se o hardware mudar. O `Tasks/3-Zen.yml` usa prefs internas do Zen (`browser.uiCustomization.state`, IDs de perfil, nomes de botões) que podem mudar entre versões do Zen; quando algo no Zen quebrar, comece por aí.

## Versões validadas

Instalações que funcionaram, da mais recente para a mais antiga. Para comparar com um problema novo, veja o que mudou entre a última linha e a versão atual. Depois de instalar e confirmar que tudo funciona, rode `bash Files/versoes.sh` na máquina e adicione a linha que ele imprime no topo da tabela. "Commit" é o estado deste repo que o `ansible-pull` aplicou.

| Data | Fedora | Kernel | GNOME | NVIDIA | Zen | Ansible | Commit |
|------|--------|--------|-------|--------|-----|---------|--------|
| 11/12/2026 | 45 | 7.3.8-300.fc45.x86_64 | 51.1 | 620.85.02 | 1.26b | 2.22.1 | |
