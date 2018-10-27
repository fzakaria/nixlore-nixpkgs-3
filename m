From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmatrixclient: 0.3.0.2 -> 0.4.0
Date: Sat, 27 Oct 2018 16:51:25 +0000
Message-ID: <49281.c433636695@nixpkgs.nixlore.dev>
In-Reply-To: <49281@nixpkgs.nixlore.dev>
References: <49281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49281#issuecomment-433636695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49281&attempt_id=30d25572-9701-4955-bdbe-b422cc81004f)

Attempted: libqmatrixclient

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/19hda3hk79ika22lsx468khxrzx4w5x4-libqmatrixclient-0.4.0
shrinking /nix/store/19hda3hk79ika22lsx468khxrzx4w5x4-libqmatrixclient-0.4.0/bin/qmc-example
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/19hda3hk79ika22lsx468khxrzx4w5x4-libqmatrixclient-0.4.0/lib  /nix/store/19hda3hk79ika22lsx468khxrzx4w5x4-libqmatrixclient-0.4.0/bin
patching script interpreter paths in /nix/store/19hda3hk79ika22lsx468khxrzx4w5x4-libqmatrixclient-0.4.0
checking for references to /build in /nix/store/19hda3hk79ika22lsx468khxrzx4w5x4-libqmatrixclient-0.4.0...
postPatchMkspecs
/nix/store/19hda3hk79ika22lsx468khxrzx4w5x4-libqmatrixclient-0.4.0
```
