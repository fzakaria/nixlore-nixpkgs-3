From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-1 -> 2.9.5-2
Date: Sat, 24 Feb 2018 07:05:36 +0000
Message-ID: <35448.c368206491@nixpkgs.nixlore.dev>
In-Reply-To: <35448@nixpkgs.nixlore.dev>
References: <35448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35448#issuecomment-368206491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35448&attempt_id=adb4f99a-b67c-4f8b-a059-952f8f401bee)

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n1w4gsm8vpypghqkar62xh3si5w2c1aw-testssl.sh-2.9.5-2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1w4gsm8vpypghqkar62xh3si5w2c1aw-testssl.sh-2.9.5-2/bin
patching script interpreter paths in /nix/store/n1w4gsm8vpypghqkar62xh3si5w2c1aw-testssl.sh-2.9.5-2
/nix/store/n1w4gsm8vpypghqkar62xh3si5w2c1aw-testssl.sh-2.9.5-2/bin/testssl.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/n1w4gsm8vpypghqkar62xh3si5w2c1aw-testssl.sh-2.9.5-2...
/nix/store/n1w4gsm8vpypghqkar62xh3si5w2c1aw-testssl.sh-2.9.5-2
```
