From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nailgun: 0.9.1 -> 1.0.0
Date: Sat, 10 Nov 2018 23:22:06 +0000
Message-ID: <50211.c437629717@nixpkgs.nixlore.dev>
In-Reply-To: <50211@nixpkgs.nixlore.dev>
References: <50211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50211#issuecomment-437629717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50211&attempt_id=a1537e9c-6021-4703-93e2-5a6f98d0b3ef)

Attempted: nailgun

Partial log (click to expand)
```
install -d /nix/store/fs9bhbsyarr1b8hl11fz2kw0n20c899j-nailgun-1.0.0/bin
install nailgun-client/target/ng /nix/store/fs9bhbsyarr1b8hl11fz2kw0n20c899j-nailgun-1.0.0/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fs9bhbsyarr1b8hl11fz2kw0n20c899j-nailgun-1.0.0
shrinking /nix/store/fs9bhbsyarr1b8hl11fz2kw0n20c899j-nailgun-1.0.0/bin/ng
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fs9bhbsyarr1b8hl11fz2kw0n20c899j-nailgun-1.0.0/bin
patching script interpreter paths in /nix/store/fs9bhbsyarr1b8hl11fz2kw0n20c899j-nailgun-1.0.0
checking for references to /build in /nix/store/fs9bhbsyarr1b8hl11fz2kw0n20c899j-nailgun-1.0.0...
/nix/store/fs9bhbsyarr1b8hl11fz2kw0n20c899j-nailgun-1.0.0
```
