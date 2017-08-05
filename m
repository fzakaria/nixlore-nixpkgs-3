From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmus is broken
Date: Sat, 05 Aug 2017 15:08:51 +0000
Message-ID: <27966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27966
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pkgs.cmus` is broken.

### Steps to reproduce

`nix-build -I nixpkgs=/path/to/nixpkgs/master -E "((import <nixpkgs> {}).cmus"`

## Technical details

* System: NixOS
* Nix version: 1.11.13
* Nixpkgs version: 9d70950bfa1e70a6c544df9982f57aa5d023ec07
* Sandboxing enabled: yes

EDIT: I previously pinged Ericson2314 due to a badly done `git bisect`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27966
