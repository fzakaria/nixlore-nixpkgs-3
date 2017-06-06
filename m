From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-systemd-231 fails to build (fail2ban dependency)
Date: Tue, 06 Jun 2017 20:26:09 +0000
Message-ID: <26431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26431
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
can't compile python-systemd-231 and thus fail2ban - probably upstream issue.

### Steps to reproduce
nix-env -i fail2ban

## Technical details

* System: 17.09pre108553.0011f9065a (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre108553.0011f9065a"
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26431
