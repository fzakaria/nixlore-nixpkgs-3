From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: 5.2.4 -> 5.2.5
Date: Mon, 08 Oct 2018 15:54:47 +0000
Message-ID: <48056.c427887339@nixpkgs.nixlore.dev>
In-Reply-To: <48056@nixpkgs.nixlore.dev>
References: <48056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48056#issuecomment-427887339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48056&attempt_id=043329ce-adab-4a0d-a9d2-5a50f7489647)

Attempted: gnuplot

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gnuplot-5.2.5.drv-0/gnuplot-5.2.5'
make[1]: Leaving directory '/private/tmp/nix-build-gnuplot-5.2.5.drv-0/gnuplot-5.2.5'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/lzaywmc3iiwypjr50gkic6n9ms23202m-gnuplot-5.2.5/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lzaywmc3iiwypjr50gkic6n9ms23202m-gnuplot-5.2.5/libexec  /nix/store/lzaywmc3iiwypjr50gkic6n9ms23202m-gnuplot-5.2.5/bin
patching script interpreter paths in /nix/store/lzaywmc3iiwypjr50gkic6n9ms23202m-gnuplot-5.2.5
/nix/store/lzaywmc3iiwypjr50gkic6n9ms23202m-gnuplot-5.2.5
```
