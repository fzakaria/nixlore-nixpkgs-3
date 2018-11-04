From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python34: remove
Date: Sun, 04 Nov 2018 10:43:09 +0000
Message-ID: <49730.c435659002@nixpkgs.nixlore.dev>
In-Reply-To: <49730@nixpkgs.nixlore.dev>
References: <49730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49730#issuecomment-435659002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49730&attempt_id=6115b7b9-9173-42c3-bbf4-aa651bae73c9)

Attempted: retroarch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4rinywkm5cxks00ihdh70dfvzmn4zjzp-retroarch-bare-1.7.1
shrinking /nix/store/4rinywkm5cxks00ihdh70dfvzmn4zjzp-retroarch-bare-1.7.1/bin/.retroarch-wrapped
gzipping man pages under /nix/store/4rinywkm5cxks00ihdh70dfvzmn4zjzp-retroarch-bare-1.7.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4rinywkm5cxks00ihdh70dfvzmn4zjzp-retroarch-bare-1.7.1/bin
patching script interpreter paths in /nix/store/4rinywkm5cxks00ihdh70dfvzmn4zjzp-retroarch-bare-1.7.1
checking for references to /build in /nix/store/4rinywkm5cxks00ihdh70dfvzmn4zjzp-retroarch-bare-1.7.1...
building '/nix/store/phzp1wh3zl91j296zhswcbc3p9phfqgy-retroarch-1.7.1.drv'...
/nix/store/9c75dmx6vhviqb10c51xkanyilpmbpwi-retroarch-1.7.1
```
