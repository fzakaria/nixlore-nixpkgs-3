From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatsort: 1.4.2.439 -> 1.5.0.456
Date: Tue, 16 Oct 2018 05:38:42 +0000
Message-ID: <48515.c430107391@nixpkgs.nixlore.dev>
In-Reply-To: <48515@nixpkgs.nixlore.dev>
References: <48515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48515#issuecomment-430107391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48515&attempt_id=a60a4c70-1704-413e-8197-b87f2315f8ca)

Attempted: fatsort

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gkr3025pzki6a0dlrgdr8ns18gs45hy9-fatsort-1.5.0.456
shrinking /nix/store/gkr3025pzki6a0dlrgdr8ns18gs45hy9-fatsort-1.5.0.456/sbin/fatsort
gzipping man pages under /nix/store/gkr3025pzki6a0dlrgdr8ns18gs45hy9-fatsort-1.5.0.456/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gkr3025pzki6a0dlrgdr8ns18gs45hy9-fatsort-1.5.0.456/sbin
patching script interpreter paths in /nix/store/gkr3025pzki6a0dlrgdr8ns18gs45hy9-fatsort-1.5.0.456
checking for references to /build in /nix/store/gkr3025pzki6a0dlrgdr8ns18gs45hy9-fatsort-1.5.0.456...
moving /nix/store/gkr3025pzki6a0dlrgdr8ns18gs45hy9-fatsort-1.5.0.456/sbin/* to /nix/store/gkr3025pzki6a0dlrgdr8ns18gs45hy9-fatsort-1.5.0.456/bin
/nix/store/gkr3025pzki6a0dlrgdr8ns18gs45hy9-fatsort-1.5.0.456
```
