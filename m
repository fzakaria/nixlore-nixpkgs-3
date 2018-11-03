From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stern: Include bash & zsh completion support
Date: Sat, 03 Nov 2018 06:08:47 +0000
Message-ID: <49668.c435563769@nixpkgs.nixlore.dev>
In-Reply-To: <49668@nixpkgs.nixlore.dev>
References: <49668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49668#issuecomment-435563769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49668&attempt_id=11a6aac4-650f-48a1-87ba-c0f86ed10597)

Attempted: stern

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vzbaw3dhkrsnqiyzx9vyq7yflsyscvld-stern-1.10.0-bin
shrinking /nix/store/vzbaw3dhkrsnqiyzx9vyq7yflsyscvld-stern-1.10.0-bin/bin/stern
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vzbaw3dhkrsnqiyzx9vyq7yflsyscvld-stern-1.10.0-bin/bin
patching script interpreter paths in /nix/store/vzbaw3dhkrsnqiyzx9vyq7yflsyscvld-stern-1.10.0-bin
checking for references to /build in /nix/store/vzbaw3dhkrsnqiyzx9vyq7yflsyscvld-stern-1.10.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/vzbaw3dhkrsnqiyzx9vyq7yflsyscvld-stern-1.10.0-bin
```
