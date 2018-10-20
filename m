From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Sat, 20 Oct 2018 03:37:48 +0000
Message-ID: <48734.c431545208@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-431545208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=625c037f-d9f4-4a38-8042-9e38b5200f22)

Attempted: cairo

Partial log (click to expand)
```
shrinking /nix/store/vfh9j9cxzaydrgw37skrbz3ji796d3c6-cairo-1.16.0-dev/bin/cairo-sphinx
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vfh9j9cxzaydrgw37skrbz3ji796d3c6-cairo-1.16.0-dev/lib  /nix/store/vfh9j9cxzaydrgw37skrbz3ji796d3c6-cairo-1.16.0-dev/bin
patching script interpreter paths in /nix/store/vfh9j9cxzaydrgw37skrbz3ji796d3c6-cairo-1.16.0-dev
/nix/store/vfh9j9cxzaydrgw37skrbz3ji796d3c6-cairo-1.16.0-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vfh9j9cxzaydrgw37skrbz3ji796d3c6-cairo-1.16.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/wspq04fsb3p8cfhk58pvwwq9wcld9sq8-cairo-1.16.0-devdoc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wspq04fsb3p8cfhk58pvwwq9wcld9sq8-cairo-1.16.0-devdoc
checking for references to /build in /nix/store/wspq04fsb3p8cfhk58pvwwq9wcld9sq8-cairo-1.16.0-devdoc...
```
