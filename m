From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biboumi: 6.1 -> 7.2
Date: Mon, 26 Feb 2018 02:08:09 +0000
Message-ID: <35556.c368369997@nixpkgs.nixlore.dev>
In-Reply-To: <35556@nixpkgs.nixlore.dev>
References: <35556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35556#issuecomment-368369997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35556&attempt_id=230d61df-9421-48ef-8d56-4c001bcafaac)

Partial log (click to expand)
```
-- Installing: /nix/store/d4rnh4qnwvfxx48nnjvgb928pjy600f5-biboumi-7.2/etc/biboumi/policy.txt
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d4rnh4qnwvfxx48nnjvgb928pjy600f5-biboumi-7.2
shrinking /nix/store/d4rnh4qnwvfxx48nnjvgb928pjy600f5-biboumi-7.2/bin/biboumi
gzipping man pages under /nix/store/d4rnh4qnwvfxx48nnjvgb928pjy600f5-biboumi-7.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d4rnh4qnwvfxx48nnjvgb928pjy600f5-biboumi-7.2/lib  /nix/store/d4rnh4qnwvfxx48nnjvgb928pjy600f5-biboumi-7.2/bin 
patching script interpreter paths in /nix/store/d4rnh4qnwvfxx48nnjvgb928pjy600f5-biboumi-7.2
checking for references to /tmp/nix-build-biboumi-7.2.drv-0 in /nix/store/d4rnh4qnwvfxx48nnjvgb928pjy600f5-biboumi-7.2...
/nix/store/d4rnh4qnwvfxx48nnjvgb928pjy600f5-biboumi-7.2
```
