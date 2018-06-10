From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.7 -> 2.2.8
Date: Sun, 10 Jun 2018 21:12:36 +0000
Message-ID: <41808.c396082416@nixpkgs.nixlore.dev>
In-Reply-To: <41808@nixpkgs.nixlore.dev>
References: <41808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41808#issuecomment-396082416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41808&attempt_id=b0ca0ba3-abdb-409a-86c6-fc5002596041)

Attempted: gnupg

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-gnupg-2.2.8.drv-0/gnupg-2.2.8'
post-installation fixup
gzipping man pages under /nix/store/68dsdz23khcdxhfl2irw02qkh8vfqk3g-gnupg-2.2.8/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/68dsdz23khcdxhfl2irw02qkh8vfqk3g-gnupg-2.2.8/lib  /nix/store/68dsdz23khcdxhfl2irw02qkh8vfqk3g-gnupg-2.2.8/libexec  /nix/store/68dsdz23khcdxhfl2irw02qkh8vfqk3g-gnupg-2.2.8/bin  /nix/store/68dsdz23khcdxhfl2irw02qkh8vfqk3g-gnupg-2.2.8/sbin
patching script interpreter paths in /nix/store/68dsdz23khcdxhfl2irw02qkh8vfqk3g-gnupg-2.2.8
/nix/store/68dsdz23khcdxhfl2irw02qkh8vfqk3g-gnupg-2.2.8/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/68dsdz23khcdxhfl2irw02qkh8vfqk3g-gnupg-2.2.8/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
moving /nix/store/68dsdz23khcdxhfl2irw02qkh8vfqk3g-gnupg-2.2.8/sbin/* to /nix/store/68dsdz23khcdxhfl2irw02qkh8vfqk3g-gnupg-2.2.8/bin
/nix/store/68dsdz23khcdxhfl2irw02qkh8vfqk3g-gnupg-2.2.8
```
