From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Mon, 12 Feb 2018 18:10:42 +0000
Message-ID: <34167.c365010355@nixpkgs.nixlore.dev>
In-Reply-To: <34167@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#issuecomment-365010355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34167&attempt_id=6b707828-2744-40c3-ad79-cbb16d8f0137)

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/f7884fmzbbbrmlqvjcrkxgb0lnkpm7yn-screenkey-0.9/bin/screenkey
shrinking RPATHs of ELF executables and libraries in /nix/store/f7884fmzbbbrmlqvjcrkxgb0lnkpm7yn-screenkey-0.9
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f7884fmzbbbrmlqvjcrkxgb0lnkpm7yn-screenkey-0.9/lib  /nix/store/f7884fmzbbbrmlqvjcrkxgb0lnkpm7yn-screenkey-0.9/bin 
patching script interpreter paths in /nix/store/f7884fmzbbbrmlqvjcrkxgb0lnkpm7yn-screenkey-0.9
checking for references to /tmp/nix-build-screenkey-0.9.drv-0 in /nix/store/f7884fmzbbbrmlqvjcrkxgb0lnkpm7yn-screenkey-0.9...
wrapping `/nix/store/f7884fmzbbbrmlqvjcrkxgb0lnkpm7yn-screenkey-0.9/bin/.screenkey-wrapped'...
/nix/store/f7884fmzbbbrmlqvjcrkxgb0lnkpm7yn-screenkey-0.9
```
