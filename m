From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimony: 0.9.2 -> 0.9.3
Date: Tue, 06 Feb 2018 15:16:33 +0000
Message-ID: <34670.c363453547@nixpkgs.nixlore.dev>
In-Reply-To: <34670@nixpkgs.nixlore.dev>
References: <34670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34670#issuecomment-363453547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34670&attempt_id=none)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lp382pb25krss36n75bbp0zg8qkn0al1-antimony-0.9.3
shrinking /nix/store/lp382pb25krss36n75bbp0zg8qkn0al1-antimony-0.9.3/bin/antimony
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lp382pb25krss36n75bbp0zg8qkn0al1-antimony-0.9.3/bin 
patching script interpreter paths in /nix/store/lp382pb25krss36n75bbp0zg8qkn0al1-antimony-0.9.3
checking for references to /tmp/nix-build-antimony-0.9.3.drv-0 in /nix/store/lp382pb25krss36n75bbp0zg8qkn0al1-antimony-0.9.3...
postPatchMkspecs
/nix/store/lp382pb25krss36n75bbp0zg8qkn0al1-antimony-0.9.3
```
