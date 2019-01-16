From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discord: 0.0.5 -> 0.0.8 [backport to release-18.09]
Date: Wed, 16 Jan 2019 01:23:49 +0000
Message-ID: <54018.c454615338@nixpkgs.nixlore.dev>
In-Reply-To: <54018@nixpkgs.nixlore.dev>
References: <54018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54018#issuecomment-454615338
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build with
```
these derivations will be built:
  /nix/store/gdm2cq422502a1cw9bmm84fzzkajmd1b-discord-0.0.7.drv
building '/nix/store/gdm2cq422502a1cw9bmm84fzzkajmd1b-discord-0.0.7.drv'...
unpacking sources
unpacking source archive /nix/store/s6f97am593xs281kvjdncgcfai481y02-discord-0.0.7.tar.gz
source root is Discord
setting SOURCE_DATE_EPOCH to timestamp 1547577376 of file Discord/postinst.sh
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
warning: working around a Linux kernel bug by creating a hole of 675840 bytes in ‘/nix/store/snj0p53ar8rr3v7wmk9dyaqxkc7vsfi3-discord-0.0.7/opt/discord/Discord’
file /nix/store/snj0p53ar8rr3v7wmk9dyaqxkc7vsfi3-discord-0.0.7/opt/discord/Discord is not a valid ELF executable (invalid SHT_ entry:1)
builder for '/nix/store/gdm2cq422502a1cw9bmm84fzzkajmd1b-discord-0.0.7.drv' failed with exit code 1
error: build of '/nix/store/gdm2cq422502a1cw9bmm84fzzkajmd1b-discord-0.0.7.drv' failed
```
