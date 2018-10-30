From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbpst: init at unstable-2018-01-11
Date: Tue, 30 Oct 2018 16:28:24 +0000
Message-ID: <49459.c434372371@nixpkgs.nixlore.dev>
In-Reply-To: <49459@nixpkgs.nixlore.dev>
References: <49459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49459#issuecomment-434372371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49459&attempt_id=7b2dfb41-a95c-44c0-aaf7-7a462dad110d)

Attempted: pbpst

Partial log (click to expand)
```
install flags: SHELL=/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash install
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c20p7c5f2f6bf6wlcsabf4f2sdqk122a-pbpst-unstable-2018-01-11
shrinking /nix/store/c20p7c5f2f6bf6wlcsabf4f2sdqk122a-pbpst-unstable-2018-01-11/bin/pbpst
gzipping man pages under /nix/store/c20p7c5f2f6bf6wlcsabf4f2sdqk122a-pbpst-unstable-2018-01-11/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c20p7c5f2f6bf6wlcsabf4f2sdqk122a-pbpst-unstable-2018-01-11/bin
patching script interpreter paths in /nix/store/c20p7c5f2f6bf6wlcsabf4f2sdqk122a-pbpst-unstable-2018-01-11
checking for references to /build in /nix/store/c20p7c5f2f6bf6wlcsabf4f2sdqk122a-pbpst-unstable-2018-01-11...
/nix/store/c20p7c5f2f6bf6wlcsabf4f2sdqk122a-pbpst-unstable-2018-01-11
```
