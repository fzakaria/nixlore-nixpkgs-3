From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astyle: 2.05.1 -> 3.1
Date: Sat, 03 Feb 2018 20:05:11 +0000
Message-ID: <34563.c362850050@nixpkgs.nixlore.dev>
In-Reply-To: <34563@nixpkgs.nixlore.dev>
References: <34563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34563#issuecomment-362850050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34563&attempt_id=da3336ac-f6eb-4eac-9cb2-ec25192be109)

Partial log (click to expand)
```
install -m 755 -d $out/bin
install -m 755 -d $out/share/doc/astyle
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9ka3xvnnia8czh9hg8x3qqjrrbvp3pac-astyle-3.1
shrinking /nix/store/9ka3xvnnia8czh9hg8x3qqjrrbvp3pac-astyle-3.1/bin/astyle
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ka3xvnnia8czh9hg8x3qqjrrbvp3pac-astyle-3.1/bin 
patching script interpreter paths in /nix/store/9ka3xvnnia8czh9hg8x3qqjrrbvp3pac-astyle-3.1
checking for references to /tmp/nix-build-astyle-3.1.drv-0 in /nix/store/9ka3xvnnia8czh9hg8x3qqjrrbvp3pac-astyle-3.1...
/nix/store/9ka3xvnnia8czh9hg8x3qqjrrbvp3pac-astyle-3.1
```
