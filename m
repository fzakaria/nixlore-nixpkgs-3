From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: 2.2.3 -> 2.2.3a
Date: Sat, 31 Mar 2018 19:57:00 +0000
Message-ID: <38249.c377719070@nixpkgs.nixlore.dev>
In-Reply-To: <38249@nixpkgs.nixlore.dev>
References: <38249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38249#issuecomment-377719070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38249&attempt_id=2eae87ea-326b-45f3-abf4-83ab3c797bcf)

Attempted: discount

Partial log (click to expand)
```
/nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -m 444 mkdio.h /nix/store/25r7fj8xpakpl79lwxkm83qdm4pmx0g3-discount-2.2.3a/include
#/nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -m 444 libmarkdown.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/25r7fj8xpakpl79lwxkm83qdm4pmx0g3-discount-2.2.3a
shrinking /nix/store/25r7fj8xpakpl79lwxkm83qdm4pmx0g3-discount-2.2.3a/bin/markdown
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/25r7fj8xpakpl79lwxkm83qdm4pmx0g3-discount-2.2.3a/lib  /nix/store/25r7fj8xpakpl79lwxkm83qdm4pmx0g3-discount-2.2.3a/bin
patching script interpreter paths in /nix/store/25r7fj8xpakpl79lwxkm83qdm4pmx0g3-discount-2.2.3a
checking for references to /build in /nix/store/25r7fj8xpakpl79lwxkm83qdm4pmx0g3-discount-2.2.3a...
/nix/store/25r7fj8xpakpl79lwxkm83qdm4pmx0g3-discount-2.2.3a
```
