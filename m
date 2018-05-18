From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbps: init at 0.52
Date: Fri, 18 May 2018 16:28:03 +0000
Message-ID: <40730.c390260978@nixpkgs.nixlore.dev>
In-Reply-To: <40730@nixpkgs.nixlore.dev>
References: <40730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40730#issuecomment-390260978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40730&attempt_id=f684a5b1-378c-4c1b-a23d-2b54cafdafe5)

Attempted: xbps

Partial log (click to expand)
```
shrinking /nix/store/r1wsgjycdda2l1qrsrjk8igina8j6ag7-xbps-0.52/bin/xbps-uhelper
shrinking /nix/store/r1wsgjycdda2l1qrsrjk8igina8j6ag7-xbps-0.52/bin/xbps-checkvers
shrinking /nix/store/r1wsgjycdda2l1qrsrjk8igina8j6ag7-xbps-0.52/bin/xbps-fbulk
shrinking /nix/store/r1wsgjycdda2l1qrsrjk8igina8j6ag7-xbps-0.52/bin/xbps-uchroot
shrinking /nix/store/r1wsgjycdda2l1qrsrjk8igina8j6ag7-xbps-0.52/bin/xbps-uunshare
gzipping man pages under /nix/store/r1wsgjycdda2l1qrsrjk8igina8j6ag7-xbps-0.52/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r1wsgjycdda2l1qrsrjk8igina8j6ag7-xbps-0.52/lib  /nix/store/r1wsgjycdda2l1qrsrjk8igina8j6ag7-xbps-0.52/bin
patching script interpreter paths in /nix/store/r1wsgjycdda2l1qrsrjk8igina8j6ag7-xbps-0.52
checking for references to /build in /nix/store/r1wsgjycdda2l1qrsrjk8igina8j6ag7-xbps-0.52...
```
