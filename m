From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.2.1 -> 2.3.11
Date: Tue, 06 Feb 2018 05:38:35 +0000
Message-ID: <34650.c363316548@nixpkgs.nixlore.dev>
In-Reply-To: <34650@nixpkgs.nixlore.dev>
References: <34650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34650#issuecomment-363316548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34650&attempt_id=7e2077b2-f41a-4363-89fb-04c587f16a9d)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6qgm8cfyh62892cka17p71y9zbbg2ynv-bear-2.3.11
shrinking /nix/store/6qgm8cfyh62892cka17p71y9zbbg2ynv-bear-2.3.11/lib/bear/libear.so
gzipping man pages under /nix/store/6qgm8cfyh62892cka17p71y9zbbg2ynv-bear-2.3.11/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6qgm8cfyh62892cka17p71y9zbbg2ynv-bear-2.3.11/lib  /nix/store/6qgm8cfyh62892cka17p71y9zbbg2ynv-bear-2.3.11/bin
patching script interpreter paths in /nix/store/6qgm8cfyh62892cka17p71y9zbbg2ynv-bear-2.3.11
/nix/store/6qgm8cfyh62892cka17p71y9zbbg2ynv-bear-2.3.11/bin/bear: interpreter directive changed from "/usr/bin/env python" to "/nix/store/pavb70y5sdpdfgx885zps9rxvc6a3iz3-python-2.7.14/bin/python"
checking for references to /build in /nix/store/6qgm8cfyh62892cka17p71y9zbbg2ynv-bear-2.3.11...
/nix/store/6qgm8cfyh62892cka17p71y9zbbg2ynv-bear-2.3.11
```
