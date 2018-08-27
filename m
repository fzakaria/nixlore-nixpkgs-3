From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.6.0 -> 1.6.1
Date: Mon, 27 Aug 2018 20:23:32 +0000
Message-ID: <45681.c416356149@nixpkgs.nixlore.dev>
In-Reply-To: <45681@nixpkgs.nixlore.dev>
References: <45681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45681#issuecomment-416356149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45681&attempt_id=85ab470d-d5c2-4673-a20e-1bbb4a8e9df8)

Attempted: hcloud

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/389nfsa378m1zki4b1f2qwjpqqx4smcx-hcloud-1.6.1-bin
shrinking /nix/store/389nfsa378m1zki4b1f2qwjpqqx4smcx-hcloud-1.6.1-bin/bin/hcloud
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/389nfsa378m1zki4b1f2qwjpqqx4smcx-hcloud-1.6.1-bin/bin
patching script interpreter paths in /nix/store/389nfsa378m1zki4b1f2qwjpqqx4smcx-hcloud-1.6.1-bin
checking for references to /build in /nix/store/389nfsa378m1zki4b1f2qwjpqqx4smcx-hcloud-1.6.1-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/389nfsa378m1zki4b1f2qwjpqqx4smcx-hcloud-1.6.1-bin
```
