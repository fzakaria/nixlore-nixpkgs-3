From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket-minimal: fix hash
Date: Sun, 02 Sep 2018 19:09:17 +0000
Message-ID: <45952.c417953016@nixpkgs.nixlore.dev>
In-Reply-To: <45952@nixpkgs.nixlore.dev>
References: <45952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45952#issuecomment-417953016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45952&attempt_id=b140ef8d-1878-492a-b048-63f257347c43)

Attempted: racket-minimal

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-racket-minimal-7.0.drv-0/racket-7.0/src/build'
make[1]: Leaving directory '/private/tmp/nix-build-racket-minimal-7.0.drv-0/racket-7.0/src/build'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/bqrq279dzvmjdgrybappjmbcgxmy20i8-racket-minimal-7.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bqrq279dzvmjdgrybappjmbcgxmy20i8-racket-minimal-7.0/lib  /nix/store/bqrq279dzvmjdgrybappjmbcgxmy20i8-racket-minimal-7.0/bin
patching script interpreter paths in /nix/store/bqrq279dzvmjdgrybappjmbcgxmy20i8-racket-minimal-7.0
/nix/store/bqrq279dzvmjdgrybappjmbcgxmy20i8-racket-minimal-7.0/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/bqrq279dzvmjdgrybappjmbcgxmy20i8-racket-minimal-7.0
```
