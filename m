From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cjdns doesn't put hostname into /etc/hosts anymore
Date: Sun, 11 Dec 2016 13:58:19 +0000
Message-ID: <21067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21067
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

on 16.09, i get the cjdns hostnames in /etc/hosts

on unstable, this is no longer the case

### Steps to reproduce

1) install cjdns on 16.09 and unstable

2) compare /etc/hosts

## Technical details

* System: NixOS: 17.03pre96925.1c50bdd (Gorilla)
* Nix version: nix-env (Nix) 1.11.4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21067
