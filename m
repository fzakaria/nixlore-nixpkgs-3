From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: 1.3.1 -> 1.5
Date: Thu, 08 Nov 2018 17:12:11 +0000
Message-ID: <49919.c437081151@nixpkgs.nixlore.dev>
In-Reply-To: <49919@nixpkgs.nixlore.dev>
References: <49919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49919#issuecomment-437081151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49919&attempt_id=03e79daf-0497-48ac-937b-b5cd5db9c1a1)

Attempted: visidata

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s3fkl7m0wlywbqw026diy7iy0a66m0b7-visidata-1.5
gzipping man pages under /nix/store/s3fkl7m0wlywbqw026diy7iy0a66m0b7-visidata-1.5/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s3fkl7m0wlywbqw026diy7iy0a66m0b7-visidata-1.5/lib  /nix/store/s3fkl7m0wlywbqw026diy7iy0a66m0b7-visidata-1.5/bin
patching script interpreter paths in /nix/store/s3fkl7m0wlywbqw026diy7iy0a66m0b7-visidata-1.5
checking for references to /build in /nix/store/s3fkl7m0wlywbqw026diy7iy0a66m0b7-visidata-1.5...
wrapping `/nix/store/s3fkl7m0wlywbqw026diy7iy0a66m0b7-visidata-1.5/bin/vd'...
/nix/store/s3fkl7m0wlywbqw026diy7iy0a66m0b7-visidata-1.5
```
