From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectral-cube: init at 0.4.2
Date: Mon, 28 May 2018 11:56:03 +0000
Message-ID: <41168.c392507322@nixpkgs.nixlore.dev>
In-Reply-To: <41168@nixpkgs.nixlore.dev>
References: <41168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41168#issuecomment-392507322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41168&attempt_id=80240524-67fc-4209-b7ba-f67844e5e0cc)

Attempted: python3.pkgs.spectral-cube

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.spectral-cube, python2.pkgs.radio_cube, python3.pkgs.radio_cube

Partial log (click to expand)
```
Requirement already satisfied: astropy in /nix/store/wykb8yl02wny74hzvx71qv69pc0hf3c2-python3.6-astropy-3.0.2/lib/python3.6/site-packages (from spectral-cube==0.4.3) (3.0.2)
Installing collected packages: spectral-cube
Successfully installed spectral-cube-0.4.3
/build/spectral-cube-0.4.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xhvfcqh4sijws02hi32m5xy87q154j57-python3.6-spectral-cube-0.4.3
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xhvfcqh4sijws02hi32m5xy87q154j57-python3.6-spectral-cube-0.4.3/lib
patching script interpreter paths in /nix/store/xhvfcqh4sijws02hi32m5xy87q154j57-python3.6-spectral-cube-0.4.3
checking for references to /build in /nix/store/xhvfcqh4sijws02hi32m5xy87q154j57-python3.6-spectral-cube-0.4.3...
```
