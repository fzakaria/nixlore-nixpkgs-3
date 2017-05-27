From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin: gdb job was killed after log exceeded 64 MB
Date: Sat, 27 May 2017 05:57:25 +0000
Message-ID: <26145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26145
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gdb on Darwin likes to output a lot it seems.

```
building of ‘/nix/store/q006jca5vxb07d9jkai6waaxsp77nf84-gdb-7.12.1’ killed after writing more than 67108864 bytes of log output
```
http://hydra.nixos.org/build/53302813

Nixpkgs master at 00672dec8a1367a1d559660aa7a125b31f3f6562

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26145
