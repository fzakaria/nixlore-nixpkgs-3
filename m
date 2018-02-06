From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lwan: init -> 0.1
Date: Tue, 06 Feb 2018 21:18:52 +0000
Message-ID: <32579.c363567791@nixpkgs.nixlore.dev>
In-Reply-To: <32579@nixpkgs.nixlore.dev>
References: <32579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32579#issuecomment-363567791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.32579&attempt_id=fbba0e77-a8c6-4826-9ffd-50325a815198)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m1fhn5af2bj5lpdgamwbx2hz7f2grqz3-lwan-0.1
shrinking /nix/store/m1fhn5af2bj5lpdgamwbx2hz7f2grqz3-lwan-0.1/bin/lwan
shrinking /nix/store/m1fhn5af2bj5lpdgamwbx2hz7f2grqz3-lwan-0.1/lib64/liblwan.so
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m1fhn5af2bj5lpdgamwbx2hz7f2grqz3-lwan-0.1/lib  /nix/store/m1fhn5af2bj5lpdgamwbx2hz7f2grqz3-lwan-0.1/lib64  /nix/store/m1fhn5af2bj5lpdgamwbx2hz7f2grqz3-lwan-0.1/bin
patching script interpreter paths in /nix/store/m1fhn5af2bj5lpdgamwbx2hz7f2grqz3-lwan-0.1
checking for references to /build in /nix/store/m1fhn5af2bj5lpdgamwbx2hz7f2grqz3-lwan-0.1...
moving /nix/store/m1fhn5af2bj5lpdgamwbx2hz7f2grqz3-lwan-0.1/lib64/* to /nix/store/m1fhn5af2bj5lpdgamwbx2hz7f2grqz3-lwan-0.1/lib
/nix/store/m1fhn5af2bj5lpdgamwbx2hz7f2grqz3-lwan-0.1
```
