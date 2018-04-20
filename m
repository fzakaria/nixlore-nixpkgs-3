From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playerctl: 0.5.0 -> 0.6.0
Date: Fri, 20 Apr 2018 08:15:09 +0000
Message-ID: <39198.c383020326@nixpkgs.nixlore.dev>
In-Reply-To: <39198@nixpkgs.nixlore.dev>
References: <39198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39198#issuecomment-383020326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39198&attempt_id=97b6a943-0ed4-4a81-a34c-0100ee055ca4)

Attempted: playerctl

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-playerctl-0.6.0.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-playerctl-0.6.0.drv-0/source'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/nqn6nn1vdarn80ag66z5d19y3avq7iws-playerctl-0.6.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nqn6nn1vdarn80ag66z5d19y3avq7iws-playerctl-0.6.0/lib  /nix/store/nqn6nn1vdarn80ag66z5d19y3avq7iws-playerctl-0.6.0/bin
patching script interpreter paths in /nix/store/nqn6nn1vdarn80ag66z5d19y3avq7iws-playerctl-0.6.0
/nix/store/nqn6nn1vdarn80ag66z5d19y3avq7iws-playerctl-0.6.0
```
