From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: rename strlcat/strlcpy to avoid conflicts, patch to fix w/musl
Date: Sat, 31 Mar 2018 05:26:02 +0000
Message-ID: <38176.c377667466@nixpkgs.nixlore.dev>
In-Reply-To: <38176@nixpkgs.nixlore.dev>
References: <38176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38176#issuecomment-377667466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38176&attempt_id=3c5269d5-d5b4-4dcf-ab97-cee97cc5b2af)

Attempted: icewm

Partial log (click to expand)
```
shrinking /nix/store/sff28173y1vami6630vwkaklxy0y294g-icewm-1.4.2/bin/icewm-menu-fdo
shrinking /nix/store/sff28173y1vami6630vwkaklxy0y294g-icewm-1.4.2/bin/icewmhint
shrinking /nix/store/sff28173y1vami6630vwkaklxy0y294g-icewm-1.4.2/bin/icewm
shrinking /nix/store/sff28173y1vami6630vwkaklxy0y294g-icewm-1.4.2/bin/icesh
gzipping man pages under /nix/store/sff28173y1vami6630vwkaklxy0y294g-icewm-1.4.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sff28173y1vami6630vwkaklxy0y294g-icewm-1.4.2/bin
patching script interpreter paths in /nix/store/sff28173y1vami6630vwkaklxy0y294g-icewm-1.4.2
/nix/store/sff28173y1vami6630vwkaklxy0y294g-icewm-1.4.2/bin/icewm-set-gnomewm: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/sff28173y1vami6630vwkaklxy0y294g-icewm-1.4.2...
```
