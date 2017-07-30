From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser-bundle-bin 7.0.2 tabs crash
Date: Sun, 30 Jul 2017 04:00:30 +0000
Message-ID: <27759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27759
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing the tor-browser from nixpkgs/master and starting it, all tabs crash with the 'Gah! This tab has crashed). 

### Steps to reproduce

nix-env -iA pkgs.tor-browser-bundle-bin
rm -rf ~/.local/share/tor-browser
tor-browser (wait for tor to start)
go anywhere

## Technical details

* System: 17.09.git.f0ac08b (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: 17.09.git.f0ac08b927M
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27759
