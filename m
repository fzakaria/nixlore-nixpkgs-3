From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_librsvg:_2.42.2_=E2=86=92_2.42.3?=
Date: Tue, 10 Apr 2018 13:14:44 +0000
Message-ID: <38680.c380093663@nixpkgs.nixlore.dev>
In-Reply-To: <38680@nixpkgs.nixlore.dev>
References: <38680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38680#issuecomment-380093663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38680&attempt_id=e10bfbed-49b1-493c-98a1-6f0ef378972f)

Attempted: cairo, librsvg

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/i0i8a2agnm77dz5z91q4k2hww74i9b8b-vala-0.38.4/lib  /nix/store/i0i8a2agnm77dz5z91q4k2hww74i9b8b-vala-0.38.4/bin
patching script interpreter paths in /nix/store/i0i8a2agnm77dz5z91q4k2hww74i9b8b-vala-0.38.4
/nix/store/i0i8a2agnm77dz5z91q4k2hww74i9b8b-vala-0.38.4/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-vala-0.38.4.drv-0 in /nix/store/i0i8a2agnm77dz5z91q4k2hww74i9b8b-vala-0.38.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/jn0435by7whz81pxyzs8lny6b8cri0by-vala-0.38.4-devdoc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jn0435by7whz81pxyzs8lny6b8cri0by-vala-0.38.4-devdoc
checking for references to /tmp/nix-build-vala-0.38.4.drv-0 in /nix/store/jn0435by7whz81pxyzs8lny6b8cri0by-vala-0.38.4-devdoc...
cannot build derivation ‘/nix/store/yb0rh713vi08wcsaxf5w8h3sycxwqv4g-librsvg-2.42.3.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/yb0rh713vi08wcsaxf5w8h3sycxwqv4g-librsvg-2.42.3.drv’ failed
```
