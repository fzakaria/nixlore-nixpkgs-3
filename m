From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Thu, 22 Nov 2018 09:21:52 +0000
Message-ID: <50900.c440965018@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-440965018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=fe527bf9-5431-414f-864e-0d019d922f7f)

Attempted: pythonPackages.drmaa, python3Packages.drmaa

Partial log (click to expand)
```
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1cdl2i67236rifaa62wkc715wcysjmjb-python2.7-drmaa-0.7.9/lib
/private/tmp/nix-build-python3.7-drmaa-0.7.9.drv-0/drmaa-0.7.9
post-installation fixup
patching script interpreter paths in /nix/store/1cdl2i67236rifaa62wkc715wcysjmjb-python2.7-drmaa-0.7.9
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h6l54qy14rf6yplp5108sb8xibgzw5pd-python3.7-drmaa-0.7.9/lib
patching script interpreter paths in /nix/store/h6l54qy14rf6yplp5108sb8xibgzw5pd-python3.7-drmaa-0.7.9
/nix/store/1cdl2i67236rifaa62wkc715wcysjmjb-python2.7-drmaa-0.7.9
/nix/store/h6l54qy14rf6yplp5108sb8xibgzw5pd-python3.7-drmaa-0.7.9
```
