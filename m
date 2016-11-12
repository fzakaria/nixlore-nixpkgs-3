From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zeal does not work
Date: Sat, 12 Nov 2016 15:21:25 +0000
Message-ID: <20368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20368
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `zeal` application does not start due to some icon issues.
It endless prints `QSystemTrayIcon::setVisible: No Icon set` again and again.

### Steps to reproduce

Use `awesome`, `konsole` and just run `zeal`.

## Technical details

* System: NixOS `17.03pre95306.a24728f (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `17.03pre95306.a24728f`
* Zeal: `0.3.1`
* awesome: `v3.5.9 (Mighty Ravendark)`
* konsole: `16.08.2`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20368
