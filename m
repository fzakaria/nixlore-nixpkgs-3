From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caddy: WARNING: File descriptor limit 1024 is too low for production servers. At least 8192 is recommended. Fix with "ulimit -n 8192".
Date: Sun, 05 Feb 2017 02:41:45 +0000
Message-ID: <22454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22454
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

set `ulimit -n 8192` for caddy user, if possible in systemd service

### Steps to reproduce

run caddy with NixOS module

## Technical details

* System: NixOS 16.09.1623.74f24c7 (Flounder)
* Nix version: 1.11.6
* Nixpkgs version: 16.09.1623.74f24c7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22454
