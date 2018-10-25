From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tikzit: init at 2.0
Date: Thu, 25 Oct 2018 15:42:49 +0000
Message-ID: <48479.c433102167@nixpkgs.nixlore.dev>
In-Reply-To: <48479@nixpkgs.nixlore.dev>
References: <48479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48479#issuecomment-433102167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48479&attempt_id=879e7732-c9db-4899-a037-c10fa61a44d7)

Attempted: tikzit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/73lczdqv3k7wbbq4j5r62w07627pi0hw-tikzit-2.0
shrinking /nix/store/73lczdqv3k7wbbq4j5r62w07627pi0hw-tikzit-2.0/bin/tikzit
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/73lczdqv3k7wbbq4j5r62w07627pi0hw-tikzit-2.0/bin
patching script interpreter paths in /nix/store/73lczdqv3k7wbbq4j5r62w07627pi0hw-tikzit-2.0
checking for references to /build in /nix/store/73lczdqv3k7wbbq4j5r62w07627pi0hw-tikzit-2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/73lczdqv3k7wbbq4j5r62w07627pi0hw-tikzit-2.0
```
