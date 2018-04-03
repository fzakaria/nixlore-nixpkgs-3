From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 17.3.6 -> 17.3.7, use llvm6
Date: Tue, 03 Apr 2018 13:15:24 +0000
Message-ID: <38385.c378245809@nixpkgs.nixlore.dev>
In-Reply-To: <38385@nixpkgs.nixlore.dev>
References: <38385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38385#issuecomment-378245809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38385&attempt_id=f8fcdc1e-8d57-4187-a8a4-93692617ebf7)

Attempted: libGL

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/m2rd1109nb9q0s82n5vadr1gx1jgins9-mesa-noglu-17.3.7-drivers
checking for references to /build in /nix/store/m2rd1109nb9q0s82n5vadr1gx1jgins9-mesa-noglu-17.3.7-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/d1vm3gyy7c5qipcaj2yfnfd87dwwysxk-mesa-noglu-17.3.7-osmesa
shrinking /nix/store/d1vm3gyy7c5qipcaj2yfnfd87dwwysxk-mesa-noglu-17.3.7-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1vm3gyy7c5qipcaj2yfnfd87dwwysxk-mesa-noglu-17.3.7-osmesa/lib
patching script interpreter paths in /nix/store/d1vm3gyy7c5qipcaj2yfnfd87dwwysxk-mesa-noglu-17.3.7-osmesa
checking for references to /build in /nix/store/d1vm3gyy7c5qipcaj2yfnfd87dwwysxk-mesa-noglu-17.3.7-osmesa...
building '/nix/store/1vfr8cjznb52q6xr8b6x1dirhas2nq43-libGL-1.0.0.drv'...
/nix/store/d5pmsqgl4wy5q8swbap5gmlhm6k1zsns-libGL-1.0.0
```
