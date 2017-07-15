From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipfs: "fusermount": executable file not found in $PATH
Date: Sat, 15 Jul 2017 23:09:03 +0000
Message-ID: <27414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27414
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When i run `ipfs mount`, I have this message : 

> ipfs: "fusermount": executable file not found in $PATH

### Steps to reproduce

`ipfs mount`

## Technical details

* System: 17.03.1506.b6f05ca54d (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: 17.03.1506.b6f05ca54d
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27414
