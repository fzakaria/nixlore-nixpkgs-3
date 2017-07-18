From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZnapZend doesn't start
Date: Tue, 18 Jul 2017 15:47:58 +0000
Message-ID: <27471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27471
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ZnapZend doesn't start on boot despite being enabled. 

```
● znapzend.service - ZnapZend - ZFS Backup System
   Loaded: loaded (/nix/store/fpj2vhcbcxk38w57nfvn0bn5dna312is-unit-znapzend.service/znapzend.service; link
   Active: inactive (dead)
```

There was a [recent pull request](https://github.com/NixOS/nixpkgs/pull/25802) that was supposed to to fix this problem, after [cherry picking it](https://github.com/johnramsden/nixpkgs/commit/e5c4b3f792a9b065ca16fc768fa35b19967387a6) into my nixpkgs channel, [my ZnapZend](https://github.com/johnramsden/nixos) still doesn't start on boot.

### Steps to reproduce

Use 17.03 release and enable ZnapZend.
Cherry pick [pr fix](https://github.com/johnramsden/nixpkgs/commit/e5c4b3f792a9b065ca16fc768fa35b19967387a6) 

## Technical details

* System: (NixOS: 17.03.git.e5c4b3f792 (Gorilla))
* Nix version: (nix-env (Nix) 1.11.11)
* Nixpkgs version: ("17.03.git.e5c4b3f792")
* Sandboxing enabled: (true)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27471
