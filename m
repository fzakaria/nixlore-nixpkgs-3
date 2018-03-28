From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vala=5F0=5F38:_0.38.4_=E2=86=92_0.38.8?=
Date: Wed, 28 Mar 2018 10:24:26 +0000
Message-ID: <36469.c376837771@nixpkgs.nixlore.dev>
In-Reply-To: <36469@nixpkgs.nixlore.dev>
References: <36469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36469#issuecomment-376837771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36469&attempt_id=3f7925f5-39bf-42b5-b7b1-c320381aba06)

Attempted: vala_0_38

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/izllhgc6hrslrsaizppnddhf8ywiz6vg-vala-0.38.8/lib  /nix/store/izllhgc6hrslrsaizppnddhf8ywiz6vg-vala-0.38.8/bin
patching script interpreter paths in /nix/store/izllhgc6hrslrsaizppnddhf8ywiz6vg-vala-0.38.8
/nix/store/izllhgc6hrslrsaizppnddhf8ywiz6vg-vala-0.38.8/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/izllhgc6hrslrsaizppnddhf8ywiz6vg-vala-0.38.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/5i7rgg92jhxgfa10zqsk5vpr5wms7jm0-vala-0.38.8-devdoc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5i7rgg92jhxgfa10zqsk5vpr5wms7jm0-vala-0.38.8-devdoc
checking for references to /build in /nix/store/5i7rgg92jhxgfa10zqsk5vpr5wms7jm0-vala-0.38.8-devdoc...
/nix/store/izllhgc6hrslrsaizppnddhf8ywiz6vg-vala-0.38.8
```
