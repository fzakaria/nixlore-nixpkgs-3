From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [18.03] Security backport for fuse (CVE-2018-10906)
Date: Thu, 25 Oct 2018 20:03:44 +0000
Message-ID: <48757.c433186652@nixpkgs.nixlore.dev>
In-Reply-To: <48757@nixpkgs.nixlore.dev>
References: <48757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48757#issuecomment-433186652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48757&attempt_id=1bcf02cb-0761-4999-891c-24bb3725694c)

Attempted: fuse, fuse3

Partial log (click to expand)
```
shrinking /nix/store/prjyf5v37qyvb6zqa7vdlbbx8dxl5ddk-fuse-2.9.8/lib/libfuse.so.2.9.8
shrinking /nix/store/prjyf5v37qyvb6zqa7vdlbbx8dxl5ddk-fuse-2.9.8/sbin/mount.fuse
gzipping man pages under /nix/store/prjyf5v37qyvb6zqa7vdlbbx8dxl5ddk-fuse-2.9.8/share/man/
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/prjyf5v37qyvb6zqa7vdlbbx8dxl5ddk-fuse-2.9.8/lib  /nix/store/prjyf5v37qyvb6zqa7vdlbbx8dxl5ddk-fuse-2.9.8/bin  /nix/store/prjyf5v37qyvb6zqa7vdlbbx8dxl5ddk-fuse-2.9.8/sbin
patching script interpreter paths in /nix/store/prjyf5v37qyvb6zqa7vdlbbx8dxl5ddk-fuse-2.9.8
checking for references to /build in /nix/store/prjyf5v37qyvb6zqa7vdlbbx8dxl5ddk-fuse-2.9.8...
moving /nix/store/prjyf5v37qyvb6zqa7vdlbbx8dxl5ddk-fuse-2.9.8/sbin/* to /nix/store/prjyf5v37qyvb6zqa7vdlbbx8dxl5ddk-fuse-2.9.8/bin
/nix/store/prjyf5v37qyvb6zqa7vdlbbx8dxl5ddk-fuse-2.9.8
/nix/store/3nb7pr950xhiqdp8qqyncll5dc44fymp-fuse-3.2.5
```
