From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2goclient: qt4 -> qt5
Date: Sun, 20 May 2018 19:44:41 +0000
Message-ID: <40811.c390506318@nixpkgs.nixlore.dev>
In-Reply-To: <40811@nixpkgs.nixlore.dev>
References: <40811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40811#issuecomment-390506318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40811&attempt_id=88a70859-8dc5-47e7-aad6-00a771354522)

Attempted: x2goclient

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l4cqqdhsx5dv71kf92v2hni8h4hzz90y-x2goclient-4.1.1.1
shrinking /nix/store/l4cqqdhsx5dv71kf92v2hni8h4hzz90y-x2goclient-4.1.1.1/bin/.x2goclient-wrapped
gzipping man pages under /nix/store/l4cqqdhsx5dv71kf92v2hni8h4hzz90y-x2goclient-4.1.1.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4cqqdhsx5dv71kf92v2hni8h4hzz90y-x2goclient-4.1.1.1/bin
patching script interpreter paths in /nix/store/l4cqqdhsx5dv71kf92v2hni8h4hzz90y-x2goclient-4.1.1.1
checking for references to /build in /nix/store/l4cqqdhsx5dv71kf92v2hni8h4hzz90y-x2goclient-4.1.1.1...
postPatchMkspecs
/nix/store/l4cqqdhsx5dv71kf92v2hni8h4hzz90y-x2goclient-4.1.1.1
```
