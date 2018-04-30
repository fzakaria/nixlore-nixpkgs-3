From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encfs: 1.9.4 -> 1.9.5
Date: Mon, 30 Apr 2018 23:36:57 +0000
Message-ID: <39772.c385559820@nixpkgs.nixlore.dev>
In-Reply-To: <39772@nixpkgs.nixlore.dev>
References: <39772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39772#issuecomment-385559820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39772&attempt_id=96686fd1-6dd1-4069-93b9-91f534cbd345)

Attempted: encfs

Partial log (click to expand)
```
shrinking /nix/store/hyf73217fw2hx4kwkl7g2bg92rkabxlw-encfs-1.9.5/bin/encfsctl
shrinking /nix/store/hyf73217fw2hx4kwkl7g2bg92rkabxlw-encfs-1.9.5/bin/encfs
shrinking /nix/store/hyf73217fw2hx4kwkl7g2bg92rkabxlw-encfs-1.9.5/lib/libencfs.so.1.9.5
gzipping man pages under /nix/store/hyf73217fw2hx4kwkl7g2bg92rkabxlw-encfs-1.9.5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hyf73217fw2hx4kwkl7g2bg92rkabxlw-encfs-1.9.5/lib  /nix/store/hyf73217fw2hx4kwkl7g2bg92rkabxlw-encfs-1.9.5/bin
patching script interpreter paths in /nix/store/hyf73217fw2hx4kwkl7g2bg92rkabxlw-encfs-1.9.5
/nix/store/hyf73217fw2hx4kwkl7g2bg92rkabxlw-encfs-1.9.5/bin/encfssh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hyf73217fw2hx4kwkl7g2bg92rkabxlw-encfs-1.9.5...
/nix/store/hyf73217fw2hx4kwkl7g2bg92rkabxlw-encfs-1.9.5
```
