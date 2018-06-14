From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink1-tool: 1.98 -> 1.98a
Date: Thu, 14 Jun 2018 16:27:38 +0000
Message-ID: <42026.c397356606@nixpkgs.nixlore.dev>
In-Reply-To: <42026@nixpkgs.nixlore.dev>
References: <42026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42026#issuecomment-397356606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42026&attempt_id=bcb3fdce-d6d2-456e-b0bb-cc1f2f0b2e13)

Attempted: blink1-tool

Partial log (click to expand)
```
install -D blink1-lib.h /nix/store/8fdnsv83lcjc6fkg2n3yfvkyz1np0k20-blink1-1.98a/include/blink1-lib.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8fdnsv83lcjc6fkg2n3yfvkyz1np0k20-blink1-1.98a
shrinking /nix/store/8fdnsv83lcjc6fkg2n3yfvkyz1np0k20-blink1-1.98a/bin/blink1-tool
shrinking /nix/store/8fdnsv83lcjc6fkg2n3yfvkyz1np0k20-blink1-1.98a/lib/libblink1.so
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8fdnsv83lcjc6fkg2n3yfvkyz1np0k20-blink1-1.98a/lib  /nix/store/8fdnsv83lcjc6fkg2n3yfvkyz1np0k20-blink1-1.98a/bin
patching script interpreter paths in /nix/store/8fdnsv83lcjc6fkg2n3yfvkyz1np0k20-blink1-1.98a
checking for references to /build in /nix/store/8fdnsv83lcjc6fkg2n3yfvkyz1np0k20-blink1-1.98a...
/nix/store/8fdnsv83lcjc6fkg2n3yfvkyz1np0k20-blink1-1.98a
```
