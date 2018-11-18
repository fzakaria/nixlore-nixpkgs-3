From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.uranium: 3.4.1 -> 3.5.1
Date: Sun, 18 Nov 2018 12:49:33 +0000
Message-ID: <50584.c439690437@nixpkgs.nixlore.dev>
In-Reply-To: <50584@nixpkgs.nixlore.dev>
References: <50584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50584#issuecomment-439690437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50584&attempt_id=8b4a5622-25ca-4c40-94ae-03f5e63a0267)

Attempted: python36Packages.uranium

Partial log (click to expand)
```
-- Installing: /nix/store/ywarv16lfgc2nfnw5m76jav89905ank3-python3.6-uranium-3.5.1/lib/uranium/plugins/ConsoleLogger/__init__.py
-- Installing: /nix/store/ywarv16lfgc2nfnw5m76jav89905ank3-python3.6-uranium-3.5.1/lib/uranium/plugins/ConsoleLogger/ConsoleLogger.py
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ywarv16lfgc2nfnw5m76jav89905ank3-python3.6-uranium-3.5.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ywarv16lfgc2nfnw5m76jav89905ank3-python3.6-uranium-3.5.1/lib
patching script interpreter paths in /nix/store/ywarv16lfgc2nfnw5m76jav89905ank3-python3.6-uranium-3.5.1
checking for references to /build in /nix/store/ywarv16lfgc2nfnw5m76jav89905ank3-python3.6-uranium-3.5.1...
postPatchMkspecs
```
