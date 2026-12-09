# dotfiles

One script that takes a fresh Mac to a working dev machine: shell, Homebrew, command-line tools, Go, git, SSH, and apps.

## Quick start

```bash
git clone https://github.com/RashadAnsari/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

Run it as yourself, not with `sudo`: the Homebrew installer refuses to run as root, and the files would be written for the wrong user. It asks for your password when it needs one.

## What it sets up

[install.sh](install.sh) runs these steps in order. Each step's script is the full list of what it installs, one line per item.

| Step | Script |
|---|---|
| Xcode Command Line Tools | [lib.sh](lib.sh) |
| zsh: Oh My Zsh, plugins, the `albino` theme, `.zshrc` and `.zshenv` | [dev/zsh/install.sh](dev/zsh/install.sh) |
| Homebrew | [dev/brew/install.sh](dev/brew/install.sh) |
| Command-line tools | [dev/tools/install.sh](dev/tools/install.sh) |
| Go and its environment | [dev/go/install.sh](dev/go/install.sh) |
| git config and aliases | [dev/git/install.sh](dev/git/install.sh) |
| SSH key, if you don't have one | [dev/ssh/install.sh](dev/ssh/install.sh) |
| Apps | [apps/install.sh](apps/install.sh) |

## Make it yours

- Skip a step: comment out its line in [install.sh](install.sh).
- Skip a tool or app: delete its line in that step's script.
- Forking: change the name and email in [dev/git/.gitconfig](dev/git/.gitconfig) and the key comment in [dev/ssh/install.sh](dev/ssh/install.sh).

## Before you run it

It **replaces** `~/.zshrc`, `~/.zshenv`, `~/.gitconfig` and `~/.config/ghostty/config.ghostty`, so back up your own versions first. Running it again is safe: the shell files are reset before anything is added to them.

## Other config

Kept here for reference; `install.sh` doesn't touch these:

- [cfg/vscode/main.code-profile](cfg/vscode/main.code-profile): VS Code profile. Import it with *Profiles > Import Profile*.
- [cfg/ansible/](cfg/ansible/): Ansible config and an inventory template.
- [cfg/docker/docker-ipv6.sh](cfg/docker/docker-ipv6.sh): turns on IPv6 in Docker.
- [cfg/cloudflare/outbound-email.md](cfg/cloudflare/outbound-email.md): sending mail from a Cloudflare Email Routing address through Gmail SMTP.

## License

[MIT](LICENSE)
