From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.13.5 -> 2.14.5
Date: Sun, 15 Jul 2018 16:32:34 +0000
Message-ID: <43570.c405102683@nixpkgs.nixlore.dev>
In-Reply-To: <43570@nixpkgs.nixlore.dev>
References: <43570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43570#issuecomment-405102683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43570&attempt_id=5a474b44-e002-4f3c-9e4d-95a5b5317114)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8r2if8xh6gzdxhwnii1ad4sir0mf44rs-FlexGet-2.14.5
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8r2if8xh6gzdxhwnii1ad4sir0mf44rs-FlexGet-2.14.5/lib  /nix/store/8r2if8xh6gzdxhwnii1ad4sir0mf44rs-FlexGet-2.14.5/bin
patching script interpreter paths in /nix/store/8r2if8xh6gzdxhwnii1ad4sir0mf44rs-FlexGet-2.14.5
checking for references to /build in /nix/store/8r2if8xh6gzdxhwnii1ad4sir0mf44rs-FlexGet-2.14.5...
wrapping `/nix/store/8r2if8xh6gzdxhwnii1ad4sir0mf44rs-FlexGet-2.14.5/bin/flexget-headless'...
wrapping `/nix/store/8r2if8xh6gzdxhwnii1ad4sir0mf44rs-FlexGet-2.14.5/bin/flexget'...
/nix/store/8r2if8xh6gzdxhwnii1ad4sir0mf44rs-FlexGet-2.14.5
```
