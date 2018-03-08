From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifsicle: 1.90 -> 1.91
Date: Thu, 08 Mar 2018 16:31:33 +0000
Message-ID: <36536.c371541914@nixpkgs.nixlore.dev>
In-Reply-To: <36536@nixpkgs.nixlore.dev>
References: <36536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36536#issuecomment-371541914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36536&attempt_id=58180e31-58c5-4a0c-b668-063966c301e6)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7852k36z8l2vfsxm3ylgm0la1ggl9c8w-gifsicle-1.91
shrinking /nix/store/7852k36z8l2vfsxm3ylgm0la1ggl9c8w-gifsicle-1.91/bin/gifdiff
shrinking /nix/store/7852k36z8l2vfsxm3ylgm0la1ggl9c8w-gifsicle-1.91/bin/gifsicle
gzipping man pages under /nix/store/7852k36z8l2vfsxm3ylgm0la1ggl9c8w-gifsicle-1.91/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7852k36z8l2vfsxm3ylgm0la1ggl9c8w-gifsicle-1.91/bin 
patching script interpreter paths in /nix/store/7852k36z8l2vfsxm3ylgm0la1ggl9c8w-gifsicle-1.91
checking for references to /tmp/nix-build-gifsicle-1.91.drv-0 in /nix/store/7852k36z8l2vfsxm3ylgm0la1ggl9c8w-gifsicle-1.91...
/nix/store/7852k36z8l2vfsxm3ylgm0la1ggl9c8w-gifsicle-1.91
```
