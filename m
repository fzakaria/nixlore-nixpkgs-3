From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [18.03] Security backport for fuse (CVE-2018-10906)
Date: Sat, 20 Oct 2018 19:00:51 +0000
Message-ID: <48757.c431609197@nixpkgs.nixlore.dev>
In-Reply-To: <48757@nixpkgs.nixlore.dev>
References: <48757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48757#issuecomment-431609197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48757&attempt_id=173430ef-b9f0-473c-8e58-652928ffeb17)

Attempted: fuse, fuse3

Partial log (click to expand)
```
shrinking /nix/store/n8ksqw61pzl0y75bcri44x7sill7z64w-fuse-2.9.8/lib/libulockmgr.so.1.0.1
shrinking /nix/store/n8ksqw61pzl0y75bcri44x7sill7z64w-fuse-2.9.8/lib/libfuse.so.2.9.8
gzipping man pages under /nix/store/n8ksqw61pzl0y75bcri44x7sill7z64w-fuse-2.9.8/share/man/
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n8ksqw61pzl0y75bcri44x7sill7z64w-fuse-2.9.8/lib  /nix/store/n8ksqw61pzl0y75bcri44x7sill7z64w-fuse-2.9.8/bin  /nix/store/n8ksqw61pzl0y75bcri44x7sill7z64w-fuse-2.9.8/sbin
patching script interpreter paths in /nix/store/n8ksqw61pzl0y75bcri44x7sill7z64w-fuse-2.9.8
checking for references to /build in /nix/store/n8ksqw61pzl0y75bcri44x7sill7z64w-fuse-2.9.8...
moving /nix/store/n8ksqw61pzl0y75bcri44x7sill7z64w-fuse-2.9.8/sbin/* to /nix/store/n8ksqw61pzl0y75bcri44x7sill7z64w-fuse-2.9.8/bin
/nix/store/n8ksqw61pzl0y75bcri44x7sill7z64w-fuse-2.9.8
/nix/store/p5ggf8i7hs21b4sigl44cf2xjlzrizfj-fuse-3.2.5
```
