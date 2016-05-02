From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nzbget can not load shared library libz.so.1
Date: Mon, 02 May 2016 18:05:15 +0000
Message-ID: <15169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15169
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nzbget can not load shared library libz.so.1
### Steps to reproduce

Use unstable channel

```
nix-env -iA nixos.nzbget
nzbget
```

Output:

```
nzbget: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```
## Technical details
- System: 16.09 Flounder
- Nix version: nix-env (Nix) 1.11.2

@pSub

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15169
