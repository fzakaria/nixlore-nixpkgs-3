From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost167: Add lockfree next_prior patch
Date: Sat, 21 Jul 2018 07:00:49 +0000
Message-ID: <43313.c406776029@nixpkgs.nixlore.dev>
In-Reply-To: <43313@nixpkgs.nixlore.dev>
References: <43313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43313#issuecomment-406776029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43313&attempt_id=ed5b2064-efdc-40e7-8e15-ab98ab11917f)

Attempted: mpd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m713fx1x5ymbpmykfm0nvbc12c1qw5xz-mpd-0.20.20
shrinking /nix/store/m713fx1x5ymbpmykfm0nvbc12c1qw5xz-mpd-0.20.20/bin/mpd
gzipping man pages under /nix/store/m713fx1x5ymbpmykfm0nvbc12c1qw5xz-mpd-0.20.20/share/man/
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m713fx1x5ymbpmykfm0nvbc12c1qw5xz-mpd-0.20.20/bin
patching script interpreter paths in /nix/store/m713fx1x5ymbpmykfm0nvbc12c1qw5xz-mpd-0.20.20
checking for references to /build in /nix/store/m713fx1x5ymbpmykfm0nvbc12c1qw5xz-mpd-0.20.20...
/nix/store/m713fx1x5ymbpmykfm0nvbc12c1qw5xz-mpd-0.20.20
```
