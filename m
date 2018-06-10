From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.0 -> 3.6.1
Date: Sun, 10 Jun 2018 08:30:37 +0000
Message-ID: <41778.c396031382@nixpkgs.nixlore.dev>
In-Reply-To: <41778@nixpkgs.nixlore.dev>
References: <41778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41778#issuecomment-396031382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41778&attempt_id=3d92f0df-fad4-49cf-934e-42543cebe95f)

Attempted: nethack

Partial log (click to expand)
```
                /usr/bin/true games perm record logfile xlogfile ; \
                chmod 0600 perm record logfile xlogfile )
true; sys/unix/hints/macosx.sh editsysconf sys/unix/sysconf /nix/store/p8cfs539l35jsbd5nqfcanf1vpdvpgmx-nethack-3.6.1/games/lib/nethackdir/sysconf; /usr/bin/true  /nix/store/p8cfs539l35jsbd5nqfcanf1vpdvpgmx-nethack-3.6.1/games/lib/nethackdir/sysconf; /usr/bin/true games /nix/store/p8cfs539l35jsbd5nqfcanf1vpdvpgmx-nethack-3.6.1/games/lib/nethackdir/sysconf; chmod 0600 /nix/store/p8cfs539l35jsbd5nqfcanf1vpdvpgmx-nethack-3.6.1/games/lib/nethackdir/sysconf;
You may also want to reinstall the man pages via the doc Makefile.
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p8cfs539l35jsbd5nqfcanf1vpdvpgmx-nethack-3.6.1/bin
patching script interpreter paths in /nix/store/p8cfs539l35jsbd5nqfcanf1vpdvpgmx-nethack-3.6.1
/nix/store/p8cfs539l35jsbd5nqfcanf1vpdvpgmx-nethack-3.6.1/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/p8cfs539l35jsbd5nqfcanf1vpdvpgmx-nethack-3.6.1
```
