From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reflex: init at 0.2.0
Date: Sat, 17 Feb 2018 00:07:38 +0000
Message-ID: <35053.c366394219@nixpkgs.nixlore.dev>
In-Reply-To: <35053@nixpkgs.nixlore.dev>
References: <35053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35053#issuecomment-366394219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35053&attempt_id=7196a823-5970-4515-942d-ddfa3856cb29)

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/55yqkag45rxp2xqb74p485qmhc69ss3b-reflex-0.2.0-bin/bin
patching script interpreter paths in /nix/store/55yqkag45rxp2xqb74p485qmhc69ss3b-reflex-0.2.0-bin
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/499w78552g20s3nsb5001vjxkk2xsp9k-reflex-0.2.0
/nix/store/499w78552g20s3nsb5001vjxkk2xsp9k-reflex-0.2.0/share/go/src/github.com/cespare/reflex/vendor/github.com/kr/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/499w78552g20s3nsb5001vjxkk2xsp9k-reflex-0.2.0/share/go/src/github.com/cespare/reflex/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/499w78552g20s3nsb5001vjxkk2xsp9k-reflex-0.2.0/share/go/src/github.com/cespare/reflex/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/55yqkag45rxp2xqb74p485qmhc69ss3b-reflex-0.2.0-bin
```
