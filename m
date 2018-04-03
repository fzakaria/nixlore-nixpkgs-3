From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 17.3.6 -> 17.3.7, use llvm6
Date: Tue, 03 Apr 2018 13:23:09 +0000
Message-ID: <38385.c378248221@nixpkgs.nixlore.dev>
In-Reply-To: <38385@nixpkgs.nixlore.dev>
References: <38385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38385#issuecomment-378248221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38385&attempt_id=b7848737-8e55-4df9-b05b-e978c55ccab3)

Attempted: libGL

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/m2rd1109nb9q0s82n5vadr1gx1jgins9-mesa-noglu-17.3.7-drivers
checking for references to /tmp/nix-build-mesa-noglu-17.3.7.drv-0 in /nix/store/m2rd1109nb9q0s82n5vadr1gx1jgins9-mesa-noglu-17.3.7-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/d1vm3gyy7c5qipcaj2yfnfd87dwwysxk-mesa-noglu-17.3.7-osmesa
shrinking /nix/store/d1vm3gyy7c5qipcaj2yfnfd87dwwysxk-mesa-noglu-17.3.7-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1vm3gyy7c5qipcaj2yfnfd87dwwysxk-mesa-noglu-17.3.7-osmesa/lib
patching script interpreter paths in /nix/store/d1vm3gyy7c5qipcaj2yfnfd87dwwysxk-mesa-noglu-17.3.7-osmesa
checking for references to /tmp/nix-build-mesa-noglu-17.3.7.drv-0 in /nix/store/d1vm3gyy7c5qipcaj2yfnfd87dwwysxk-mesa-noglu-17.3.7-osmesa...
building path(s) ‘/nix/store/45z48c58z75zrvaai58a989636s9yhha-libGL-1.0.0-dev’, ‘/nix/store/d5pmsqgl4wy5q8swbap5gmlhm6k1zsns-libGL-1.0.0’
/nix/store/d5pmsqgl4wy5q8swbap5gmlhm6k1zsns-libGL-1.0.0
```
