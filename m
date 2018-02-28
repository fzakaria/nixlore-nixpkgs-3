From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munge: 0.5.12 -> 0.5.13
Date: Wed, 28 Feb 2018 07:36:48 +0000
Message-ID: <35911.c369147706@nixpkgs.nixlore.dev>
In-Reply-To: <35911@nixpkgs.nixlore.dev>
References: <35911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35911#issuecomment-369147706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35911&attempt_id=bf114c79-0314-4769-a9a5-5a644c85cebb)

Partial log (click to expand)
```
shrinking /nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13/bin/unmunge
shrinking /nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13/bin/munge
shrinking /nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13/lib/libmunge.so.2.0.0
gzipping man pages under /nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13/lib  /nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13/bin  /nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13/sbin
patching script interpreter paths in /nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13
checking for references to /build in /nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13...
moving /nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13/sbin/* to /nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13/bin
/nix/store/mkq8vlnygb8qv9pycc8gdygb7ymsf4xa-munge-0.5.13
```
