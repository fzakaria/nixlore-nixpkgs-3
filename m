From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pamix: 1.5 -> 1.6
Date: Sat, 24 Feb 2018 07:45:27 +0000
Message-ID: <35437.c368208613@nixpkgs.nixlore.dev>
In-Reply-To: <35437@nixpkgs.nixlore.dev>
References: <35437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35437#issuecomment-368208613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35437&attempt_id=a3408c30-5a4a-487b-9bd9-553a863c92c4)

Partial log (click to expand)
```
-- Installing: /nix/store/yljyp3d7ibz0vbm9bg9km4q5y96mfkg7-pamix-1.6/share/man/man1/pamix.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yljyp3d7ibz0vbm9bg9km4q5y96mfkg7-pamix-1.6
shrinking /nix/store/yljyp3d7ibz0vbm9bg9km4q5y96mfkg7-pamix-1.6/bin/pamix
gzipping man pages under /nix/store/yljyp3d7ibz0vbm9bg9km4q5y96mfkg7-pamix-1.6/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yljyp3d7ibz0vbm9bg9km4q5y96mfkg7-pamix-1.6/bin 
patching script interpreter paths in /nix/store/yljyp3d7ibz0vbm9bg9km4q5y96mfkg7-pamix-1.6
checking for references to /tmp/nix-build-pamix-1.6.drv-0 in /nix/store/yljyp3d7ibz0vbm9bg9km4q5y96mfkg7-pamix-1.6...
/nix/store/yljyp3d7ibz0vbm9bg9km4q5y96mfkg7-pamix-1.6
```
