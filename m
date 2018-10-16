From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] x11vnc: 0.9.13 -> 0.9.15
Date: Tue, 16 Oct 2018 06:55:45 +0000
Message-ID: <48459.c430122503@nixpkgs.nixlore.dev>
In-Reply-To: <48459@nixpkgs.nixlore.dev>
References: <48459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48459#issuecomment-430122503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48459&attempt_id=4e768c51-a095-4b25-965d-deb205ba408a)

Attempted: x11vnc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h9yhsk1hxmi7j8sqy4zldpb44ir3ja7c-x11vnc-0.9.15
shrinking /nix/store/h9yhsk1hxmi7j8sqy4zldpb44ir3ja7c-x11vnc-0.9.15/bin/x11vnc
gzipping man pages under /nix/store/h9yhsk1hxmi7j8sqy4zldpb44ir3ja7c-x11vnc-0.9.15/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9yhsk1hxmi7j8sqy4zldpb44ir3ja7c-x11vnc-0.9.15/bin
patching script interpreter paths in /nix/store/h9yhsk1hxmi7j8sqy4zldpb44ir3ja7c-x11vnc-0.9.15
/nix/store/h9yhsk1hxmi7j8sqy4zldpb44ir3ja7c-x11vnc-0.9.15/bin/Xdummy: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/h9yhsk1hxmi7j8sqy4zldpb44ir3ja7c-x11vnc-0.9.15...
/nix/store/h9yhsk1hxmi7j8sqy4zldpb44ir3ja7c-x11vnc-0.9.15
```
