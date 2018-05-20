From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libngspice: 26 -> 27
Date: Sun, 20 May 2018 22:58:00 +0000
Message-ID: <40843.c390519325@nixpkgs.nixlore.dev>
In-Reply-To: <40843@nixpkgs.nixlore.dev>
References: <40843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40843#issuecomment-390519325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40843&attempt_id=f1d5e370-a1e3-450f-bd45-420bbd6df51a)

Attempted: libngspice

Partial log (click to expand)
```
shrinking /nix/store/fagdv8kk8md9flgnx8m3azmkzpz6q1q1-libngspice-27/lib/ngspice/digital.cm
shrinking /nix/store/fagdv8kk8md9flgnx8m3azmkzpz6q1q1-libngspice-27/lib/ngspice/xtraevt.cm
shrinking /nix/store/fagdv8kk8md9flgnx8m3azmkzpz6q1q1-libngspice-27/lib/ngspice/spice2poly.cm
shrinking /nix/store/fagdv8kk8md9flgnx8m3azmkzpz6q1q1-libngspice-27/lib/ngspice/xtradev.cm
shrinking /nix/store/fagdv8kk8md9flgnx8m3azmkzpz6q1q1-libngspice-27/lib/libngspice.so.0.0.0
gzipping man pages under /nix/store/fagdv8kk8md9flgnx8m3azmkzpz6q1q1-libngspice-27/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fagdv8kk8md9flgnx8m3azmkzpz6q1q1-libngspice-27/lib  /nix/store/fagdv8kk8md9flgnx8m3azmkzpz6q1q1-libngspice-27/bin
patching script interpreter paths in /nix/store/fagdv8kk8md9flgnx8m3azmkzpz6q1q1-libngspice-27
checking for references to /build in /nix/store/fagdv8kk8md9flgnx8m3azmkzpz6q1q1-libngspice-27...
```
