From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x11vnc: 0.9.13 -> 0.9.15, adding maintainer
Date: Wed, 17 Oct 2018 18:38:30 +0000
Message-ID: <48613.c430741557@nixpkgs.nixlore.dev>
In-Reply-To: <48613@nixpkgs.nixlore.dev>
References: <48613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48613#issuecomment-430741557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48613&attempt_id=f73f2a74-cb48-4420-80a0-9e686f523a16)

Attempted: x11vnc

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6wxnfs4jzqldfd7zwh402d9r3c3956kd-x11vnc-0.9.15
shrinking /nix/store/6wxnfs4jzqldfd7zwh402d9r3c3956kd-x11vnc-0.9.15/bin/x11vnc
gzipping man pages under /nix/store/6wxnfs4jzqldfd7zwh402d9r3c3956kd-x11vnc-0.9.15/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6wxnfs4jzqldfd7zwh402d9r3c3956kd-x11vnc-0.9.15/bin
patching script interpreter paths in /nix/store/6wxnfs4jzqldfd7zwh402d9r3c3956kd-x11vnc-0.9.15
checking for references to /build in /nix/store/6wxnfs4jzqldfd7zwh402d9r3c3956kd-x11vnc-0.9.15...
/nix/store/6wxnfs4jzqldfd7zwh402d9r3c3956kd-x11vnc-0.9.15
```
