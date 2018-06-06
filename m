From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: 5.2.3 -> 5.2.4
Date: Wed, 06 Jun 2018 00:29:11 +0000
Message-ID: <41505.c394902183@nixpkgs.nixlore.dev>
In-Reply-To: <41505@nixpkgs.nixlore.dev>
References: <41505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41505#issuecomment-394902183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41505&attempt_id=13c24ec7-5a01-4204-9db4-18f4615b66f6)

Attempted: gnuplot

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gnuplot-5.2.4.drv-0/gnuplot-5.2.4'
make[1]: Leaving directory '/private/tmp/nix-build-gnuplot-5.2.4.drv-0/gnuplot-5.2.4'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/ril8a15dxkiigak4gah58316zglam7km-gnuplot-5.2.4/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ril8a15dxkiigak4gah58316zglam7km-gnuplot-5.2.4/libexec  /nix/store/ril8a15dxkiigak4gah58316zglam7km-gnuplot-5.2.4/bin
patching script interpreter paths in /nix/store/ril8a15dxkiigak4gah58316zglam7km-gnuplot-5.2.4
/nix/store/ril8a15dxkiigak4gah58316zglam7km-gnuplot-5.2.4
```
