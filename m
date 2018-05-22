From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.iris: init at 3.1.0
Date: Tue, 22 May 2018 05:49:05 +0000
Message-ID: <40909.c390870661@nixpkgs.nixlore.dev>
In-Reply-To: <40909@nixpkgs.nixlore.dev>
References: <40909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40909#issuecomment-390870661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40909&attempt_id=e2b1b5df-b72f-4b19-b993-0fc13aeaedd6)

Attempted: coqPackages.iris, coqPackages_8_8.iris

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xbxkza2cwclw4qcana57x87gzwbjjqvg-coq8.8-iris-3.1.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xbxkza2cwclw4qcana57x87gzwbjjqvg-coq8.8-iris-3.1.0/lib
patching script interpreter paths in /nix/store/xbxkza2cwclw4qcana57x87gzwbjjqvg-coq8.8-iris-3.1.0
checking for references to /build in /nix/store/xbxkza2cwclw4qcana57x87gzwbjjqvg-coq8.8-iris-3.1.0...
/nix/store/dhf20w3izxkq0d6l9p786ak9kssysb4h-coq8.7-iris-3.1.0
/nix/store/xbxkza2cwclw4qcana57x87gzwbjjqvg-coq8.8-iris-3.1.0
```
