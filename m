From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2fs-tools: fix cross compilation
Date: Thu, 29 Nov 2018 11:17:29 +0000
Message-ID: <51204.c442797627@nixpkgs.nixlore.dev>
In-Reply-To: <51204@nixpkgs.nixlore.dev>
References: <51204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51204#issuecomment-442797627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51204&attempt_id=bc70bcab-d09a-409e-95ef-e9d567b8b29e)

Attempted: f2fs-tools, pkgsCross.aarch64-multiplatform.f2fs-tools

Partial log (click to expand)
```
shrinking /nix/store/40lf1cpjw54f3w54prqnagnxcpn2brl1-f2fs-tools-1.11.0/lib/libf2fs_format.so.4.0.0
shrinking /nix/store/40lf1cpjw54f3w54prqnagnxcpn2brl1-f2fs-tools-1.11.0/lib/libf2fs.so.5.0.0
gzipping man pages under /nix/store/40lf1cpjw54f3w54prqnagnxcpn2brl1-f2fs-tools-1.11.0/share/man/
strip is /nix/store/kjh00kmvpdvy82y17rxgj41c908my324-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/40lf1cpjw54f3w54prqnagnxcpn2brl1-f2fs-tools-1.11.0/lib  /nix/store/40lf1cpjw54f3w54prqnagnxcpn2brl1-f2fs-tools-1.11.0/sbin
patching script interpreter paths in /nix/store/40lf1cpjw54f3w54prqnagnxcpn2brl1-f2fs-tools-1.11.0
checking for references to /build/ in /nix/store/40lf1cpjw54f3w54prqnagnxcpn2brl1-f2fs-tools-1.11.0...
moving /nix/store/40lf1cpjw54f3w54prqnagnxcpn2brl1-f2fs-tools-1.11.0/sbin/* to /nix/store/40lf1cpjw54f3w54prqnagnxcpn2brl1-f2fs-tools-1.11.0/bin
/nix/store/nl6s68ghv4mqlmz2aygccag7i9596il0-f2fs-tools-1.11.0
/nix/store/40lf1cpjw54f3w54prqnagnxcpn2brl1-f2fs-tools-1.11.0
```
