From: "KaiLemke" <KaiLemke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slim starts without xauth
Date: Sun, 14 May 2017 14:54:41 +0000
Message-ID: <25780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25780
X-GitHub-Login: KaiLemke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

display-manager[727]: /nix/store/f8xgfgh4x18pz6ag50yijz2dh2v28266-xauth-1.0.9/bin/xauth:  file /var/run/slim.auth does not exist

With lightdm as display manager this doesn't occure.

### Steps to reproduce

enable slim as display manager without further config

## Technical details

* System: 17.03.1098.a162c6c828 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.1098.a162c6c828
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25780
