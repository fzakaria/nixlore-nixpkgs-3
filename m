From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.90 -> 4.90.1
Date: Sat, 10 Feb 2018 19:28:11 +0000
Message-ID: <34816.c364682702@nixpkgs.nixlore.dev>
In-Reply-To: <34816@nixpkgs.nixlore.dev>
References: <34816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34816#issuecomment-364682702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34816&attempt_id=32c7d840-67ce-41b8-8787-06499c374904)

Partial log (click to expand)
```
gzipping man pages under /nix/store/0bzls42hkzb9g8yf7c6jsyhj632b3rxc-exim-4.90.1/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0bzls42hkzb9g8yf7c6jsyhj632b3rxc-exim-4.90.1/bin
patching script interpreter paths in /nix/store/0bzls42hkzb9g8yf7c6jsyhj632b3rxc-exim-4.90.1
/nix/store/0bzls42hkzb9g8yf7c6jsyhj632b3rxc-exim-4.90.1/bin/exiwhat: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/0bzls42hkzb9g8yf7c6jsyhj632b3rxc-exim-4.90.1/bin/exinext: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/0bzls42hkzb9g8yf7c6jsyhj632b3rxc-exim-4.90.1/bin/exim_checkaccess: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/0bzls42hkzb9g8yf7c6jsyhj632b3rxc-exim-4.90.1/bin/exicyclog: interpreter directive changed from " /bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/0bzls42hkzb9g8yf7c6jsyhj632b3rxc-exim-4.90.1...
/nix/store/0bzls42hkzb9g8yf7c6jsyhj632b3rxc-exim-4.90.1
```
