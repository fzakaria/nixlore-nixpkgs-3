From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 2.7 -> 2.7.1
Date: Thu, 28 Jun 2018 21:03:33 +0000
Message-ID: <42726.c401172671@nixpkgs.nixlore.dev>
In-Reply-To: <42726@nixpkgs.nixlore.dev>
References: <42726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42726#issuecomment-401172671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42726&attempt_id=51faec85-1da2-493d-9917-67cf3e4b131e)

Attempted: bison2

Partial log (click to expand)
```
make[1]: Leaving directory '/build/bison-2.7.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/byri22s0qixaiwy120gsdpgm32kr3bj8-bison-2.7.1
shrinking /nix/store/byri22s0qixaiwy120gsdpgm32kr3bj8-bison-2.7.1/bin/bison
gzipping man pages under /nix/store/byri22s0qixaiwy120gsdpgm32kr3bj8-bison-2.7.1/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/byri22s0qixaiwy120gsdpgm32kr3bj8-bison-2.7.1/lib  /nix/store/byri22s0qixaiwy120gsdpgm32kr3bj8-bison-2.7.1/bin
patching script interpreter paths in /nix/store/byri22s0qixaiwy120gsdpgm32kr3bj8-bison-2.7.1
/nix/store/byri22s0qixaiwy120gsdpgm32kr3bj8-bison-2.7.1/bin/yacc: interpreter directive changed from " /bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/byri22s0qixaiwy120gsdpgm32kr3bj8-bison-2.7.1...
```
