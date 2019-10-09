From: "siscia" <siscia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc-iconv does not build using a custom store location
Date: Wed, 09 Oct 2019 12:47:58 +0000
Message-ID: <70856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70856
X-GitHub-Login: siscia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Impossible to compile glibc-iconv, it exit with error: 

I tried to get help in the forum without, yet, much success: https://discourse.nixos.org/t/error-in-installing-glibc-iconv/4296

**To Reproduce**
Steps to reproduce the behavior:
1. run the docker image siscia/nix-ubuntu:latest
2. su - ubuntu
3. nix-env -i glibc-iconv

**Expected behavior**
It should install glibc-iconv

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70856
