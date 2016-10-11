From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: powerline-config tmux setup fails in 16.09 due to out-of-date powerline vs. new tmux
Date: Tue, 11 Oct 2016 22:27:18 +0000
Message-ID: <19466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19466
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you use powerline with tmux, `powerline-config tmux setup` fails with a message about 'unknown option: status-utf8'. This is fixed in newer Powerline releases
### Steps to reproduce

Install powerline and tmux and run `powerline-config tmux setup` on NixOS 16.09 or newer, or from nixpkgs-16.09.
## Technical details
- System:16.09.git.6f41624
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "16.09.git.6f41624"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19466
