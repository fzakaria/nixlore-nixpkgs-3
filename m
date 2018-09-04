From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thonny: init at 3.0.0b3
Date: Tue, 04 Sep 2018 04:08:43 +0000
Message-ID: <45632.c418235490@nixpkgs.nixlore.dev>
In-Reply-To: <45632@nixpkgs.nixlore.dev>
References: <45632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45632#issuecomment-418235490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45632&attempt_id=8a390334-9a14-4c4f-9afc-072e6732a0e3)

Attempted: thonny

Partial log (click to expand)
```
Successfully installed thonny-3.0.0b3
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g6af0dwpp3h35d6h1wpvl3rpr96szgqi-thonny-3.0.0b3
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6af0dwpp3h35d6h1wpvl3rpr96szgqi-thonny-3.0.0b3/lib  /nix/store/g6af0dwpp3h35d6h1wpvl3rpr96szgqi-thonny-3.0.0b3/bin
patching script interpreter paths in /nix/store/g6af0dwpp3h35d6h1wpvl3rpr96szgqi-thonny-3.0.0b3
checking for references to /build in /nix/store/g6af0dwpp3h35d6h1wpvl3rpr96szgqi-thonny-3.0.0b3...
wrapping `/nix/store/g6af0dwpp3h35d6h1wpvl3rpr96szgqi-thonny-3.0.0b3/bin/.thonny-wrapped'...
/nix/store/g6af0dwpp3h35d6h1wpvl3rpr96szgqi-thonny-3.0.0b3
```
