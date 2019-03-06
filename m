From: "SchrodingerZhu" <SchrodingerZhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The installation of linux kernel 5.0 hardened is broken
Date: Wed, 06 Mar 2019 00:57:35 +0000
Message-ID: <56931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56931
X-GitHub-Login: SchrodingerZhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The compilation of kernel source is stopped of an error:
```
modDirVersion 5.0.0-rc8 specified in the Nix expression is wrong, it should be: 5.0.0-rc8-hardened
```
Also Nvidia-beta falied to compile. seems that a CONSTANT `AS_***` should be changed.
### Steps to reproduce

Just compile it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56931
