From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux 4.7.3 keyboard not working
Date: Thu, 08 Sep 2016 23:35:27 +0000
Message-ID: <18451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18451
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Linux Kernel 4.7.3 seems broken, as my laptops keyboard doesn't work.
experienced by the arch community too: https://bugs.archlinux.org/task/50700
### Steps to reproduce

update, reboot - 4.6 and 4.7.2 work, 4.7.3 doesn't
## Technical details
- nixos-version: 17.03.git.8179a23 (Gorilla)
- nix-env --version: nix-env (Nix) 1.11.4
- nix-instantiate --eval github/nixpkgs -A lib.nixpkgsVersion: "17.03.git.515bc7c"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18451
