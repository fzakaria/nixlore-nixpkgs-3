From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.44.0_=E2=86=92_0.45.1?=
Date: Wed, 28 Mar 2018 06:13:22 +0000
Message-ID: <37935.c376773534@nixpkgs.nixlore.dev>
In-Reply-To: <37935@nixpkgs.nixlore.dev>
References: <37935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37935#issuecomment-376773534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37935&attempt_id=3d45cfb8-45cb-4c6f-a2d3-cc5fe00d8f64)

Attempted: systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/fj7csn12vkxiyk23hv2ypa3nnsi64f8p-systemd-238-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fj7csn12vkxiyk23hv2ypa3nnsi64f8p-systemd-238-man
checking for references to /tmp/nix-build-systemd-238.drv-0 in /nix/store/fj7csn12vkxiyk23hv2ypa3nnsi64f8p-systemd-238-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/s1r5fa0zs58rjmj57wwd0ld6597xq1ww-systemd-238-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/b
in/strip
stripping (with command strip and flags -S) in /nix/store/s1r5fa0zs58rjmj57wwd0ld6597xq1ww-systemd-238-dev/lib 
patching script interpreter paths in /nix/store/s1r5fa0zs58rjmj57wwd0ld6597xq1ww-systemd-238-dev
checking for references to /tmp/nix-build-systemd-238.drv-0 in /nix/store/s1r5fa0zs58rjmj57wwd0ld6597xq1ww-systemd-238-dev...
```
