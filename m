From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-system-monitor: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 06:33:36 +0000
Message-ID: <43187.c403266063@nixpkgs.nixlore.dev>
In-Reply-To: <43187@nixpkgs.nixlore.dev>
References: <43187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43187#issuecomment-403266063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43187&attempt_id=9d63f9f5-dfc4-4b83-b271-5427167c1b38)

Attempted: mate.mate-system-monitor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9cg0m5am5zx83q09pd236m4chpsycbbd-mate-system-monitor-1.21.0
shrinking /nix/store/9cg0m5am5zx83q09pd236m4chpsycbbd-mate-system-monitor-1.21.0/libexec/mate-system-monitor/.msm-renice-wrapped
shrinking /nix/store/9cg0m5am5zx83q09pd236m4chpsycbbd-mate-system-monitor-1.21.0/libexec/mate-system-monitor/.msm-kill-wrapped
shrinking /nix/store/9cg0m5am5zx83q09pd236m4chpsycbbd-mate-system-monitor-1.21.0/bin/.mate-system-monitor-wrapped
gzipping man pages under /nix/store/9cg0m5am5zx83q09pd236m4chpsycbbd-mate-system-monitor-1.21.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9cg0m5am5zx83q09pd236m4chpsycbbd-mate-system-monitor-1.21.0/libexec  /nix/store/9cg0m5am5zx83q09pd236m4chpsycbbd-mate-system-monitor-1.21.0/bin
patching script interpreter paths in /nix/store/9cg0m5am5zx83q09pd236m4chpsycbbd-mate-system-monitor-1.21.0
checking for references to /build in /nix/store/9cg0m5am5zx83q09pd236m4chpsycbbd-mate-system-monitor-1.21.0...
/nix/store/9cg0m5am5zx83q09pd236m4chpsycbbd-mate-system-monitor-1.21.0
```
