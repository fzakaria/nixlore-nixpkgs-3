From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvkbd: 3.8 -> 3.9
Date: Sat, 10 Mar 2018 03:26:46 +0000
Message-ID: <36725.c371998955@nixpkgs.nixlore.dev>
In-Reply-To: <36725@nixpkgs.nixlore.dev>
References: <36725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36725#issuecomment-371998955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36725&attempt_id=1c29532c-acc4-4d23-be7f-73e7b819ed10)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/254qz2nmlqkyzn1hv598i5y9spx50wji-xvkbd-3.9/man to /nix/store/254qz2nmlqkyzn1hv598i5y9spx50wji-xvkbd-3.9/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/254qz2nmlqkyzn1hv598i5y9spx50wji-xvkbd-3.9
shrinking /nix/store/254qz2nmlqkyzn1hv598i5y9spx50wji-xvkbd-3.9/bin/xvkbd
gzipping man pages under /nix/store/254qz2nmlqkyzn1hv598i5y9spx50wji-xvkbd-3.9/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/254qz2nmlqkyzn1hv598i5y9spx50wji-xvkbd-3.9/bin 
patching script interpreter paths in /nix/store/254qz2nmlqkyzn1hv598i5y9spx50wji-xvkbd-3.9
checking for references to /tmp/nix-build-xvkbd-3.9.drv-0 in /nix/store/254qz2nmlqkyzn1hv598i5y9spx50wji-xvkbd-3.9...
/nix/store/254qz2nmlqkyzn1hv598i5y9spx50wji-xvkbd-3.9
```
