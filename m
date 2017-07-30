From: "grantwwu" <grantwwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.6-deluge-1.3.13 does not install
Date: Sun, 30 Jul 2017 00:35:55 +0000
Message-ID: <27757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27757
X-GitHub-Login: grantwwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
python3.6-deluge-1.3.13 does not install

### Steps to reproduce
```
grantwu@allegheny:~ ⇒ nix-env -i python3.6-deluge-1.3.13

installing ‘python3.6-deluge-1.3.13’
error: pygtk-2.24.0 not supported for interpreter python3.6m
(use ‘--show-trace’ to show detailed location information)
```
## Technical details

* System: Ubuntu 16.04.2 LTS
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`): "17.09pre111388.00512470ec"
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`): "grep: /etc/nix/nix.conf: No such file or directory" (What am I supposed to do here?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27757
