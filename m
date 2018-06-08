From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.9.0 -> 2.10.0
Date: Fri, 08 Jun 2018 10:30:22 +0000
Message-ID: <41669.c395720682@nixpkgs.nixlore.dev>
In-Reply-To: <41669@nixpkgs.nixlore.dev>
References: <41669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41669#issuecomment-395720682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41669&attempt_id=a152dcbc-6933-4c0e-b678-06c2f36c85e1)

Attempted: mbedtls

Partial log (click to expand)
```
test_suite_xtea ................................................... PASS
------------------------------------------------------------------------
PASSED (61 suites, 6533 tests run)
installing
install flags: SHELL=/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash SHARED=1 DLEXT=dylib DESTDIR=\$\{out\} install
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/prhwrmr7sh4bizvsig0dfxdx6kd9jjsn-mbedtls-2.10.0/lib  /nix/store/prhwrmr7sh4bizvsig0dfxdx6kd9jjsn-mbedtls-2.10.0/bin
patching script interpreter paths in /nix/store/prhwrmr7sh4bizvsig0dfxdx6kd9jjsn-mbedtls-2.10.0
/nix/store/prhwrmr7sh4bizvsig0dfxdx6kd9jjsn-mbedtls-2.10.0
```
