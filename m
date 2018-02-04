From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucl: patch shebang configure so full-featured 'bash' is used, fix
Date: Sun, 04 Feb 2018 16:45:29 +0000
Message-ID: <34592.c362920900@nixpkgs.nixlore.dev>
In-Reply-To: <34592@nixpkgs.nixlore.dev>
References: <34592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34592#issuecomment-362920900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34592&attempt_id=df7abf55-f487-4399-8358-dda75d51a63f)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/ucl-1.03'
make[1]: Leaving directory '/build/ucl-1.03'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fnh15lyd7wdqlid0a8fjalnyzzf0brbh-ucl-1.03
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnh15lyd7wdqlid0a8fjalnyzzf0brbh-ucl-1.03/lib
patching script interpreter paths in /nix/store/fnh15lyd7wdqlid0a8fjalnyzzf0brbh-ucl-1.03
checking for references to /build in /nix/store/fnh15lyd7wdqlid0a8fjalnyzzf0brbh-ucl-1.03...
/nix/store/fnh15lyd7wdqlid0a8fjalnyzzf0brbh-ucl-1.03
```
