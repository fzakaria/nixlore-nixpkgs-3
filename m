From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: 2.4.12 -> 2.4.14
Date: Mon, 07 May 2018 13:56:01 +0000
Message-ID: <40126.c387072580@nixpkgs.nixlore.dev>
In-Reply-To: <40126@nixpkgs.nixlore.dev>
References: <40126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40126#issuecomment-387072580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40126&attempt_id=711cee06-1ba3-4f21-b0aa-e108428f5d39)

Attempted: bzflag

Partial log (click to expand)
```
shrinking /nix/store/z93gp3xa0spbywriag5pg04k2yy8jy3z-bzflag-2.4.14/lib/bzflag/teamflagreset.so
shrinking /nix/store/z93gp3xa0spbywriag5pg04k2yy8jy3z-bzflag-2.4.14/lib/bzflag/thiefControl.so
shrinking /nix/store/z93gp3xa0spbywriag5pg04k2yy8jy3z-bzflag-2.4.14/lib/bzflag/timedctf.so
shrinking /nix/store/z93gp3xa0spbywriag5pg04k2yy8jy3z-bzflag-2.4.14/lib/bzflag/TimeLimit.so
shrinking /nix/store/z93gp3xa0spbywriag5pg04k2yy8jy3z-bzflag-2.4.14/lib/bzflag/wwzones.so
gzipping man pages under /nix/store/z93gp3xa0spbywriag5pg04k2yy8jy3z-bzflag-2.4.14/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z93gp3xa0spbywriag5pg04k2yy8jy3z-bzflag-2.4.14/lib  /nix/store/z93gp3xa0spbywriag5pg04k2yy8jy3z-bzflag-2.4.14/bin
patching script interpreter paths in /nix/store/z93gp3xa0spbywriag5pg04k2yy8jy3z-bzflag-2.4.14
checking for references to /build in /nix/store/z93gp3xa0spbywriag5pg04k2yy8jy3z-bzflag-2.4.14...
```
