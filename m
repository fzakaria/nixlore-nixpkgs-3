From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fs-uae: 2.8.3 -> 2.8.4
Date: Sun, 18 Mar 2018 18:15:03 +0000
Message-ID: <37295.c374026434@nixpkgs.nixlore.dev>
In-Reply-To: <37295@nixpkgs.nixlore.dev>
References: <37295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37295#issuecomment-374026434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37295&attempt_id=8e92899f-22c1-42a8-b761-33beadf569e7)

Attempted: fsuae

Partial log (click to expand)
```
make[1]: Leaving directory '/build/fs-uae-2.8.4'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bdk975vvbq5jamw2dsvp88d01s5v70r0-fs-uae-2.8.4
shrinking /nix/store/bdk975vvbq5jamw2dsvp88d01s5v70r0-fs-uae-2.8.4/bin/fs-uae
shrinking /nix/store/bdk975vvbq5jamw2dsvp88d01s5v70r0-fs-uae-2.8.4/bin/fs-uae-device-helper
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bdk975vvbq5jamw2dsvp88d01s5v70r0-fs-uae-2.8.4/bin
patching script interpreter paths in /nix/store/bdk975vvbq5jamw2dsvp88d01s5v70r0-fs-uae-2.8.4
checking for references to /build in /nix/store/bdk975vvbq5jamw2dsvp88d01s5v70r0-fs-uae-2.8.4...
```
