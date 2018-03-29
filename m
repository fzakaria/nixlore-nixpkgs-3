From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptex: 2.1.28 -> 2.1.33
Date: Thu, 29 Mar 2018 19:02:07 +0000
Message-ID: <38062.c377339039@nixpkgs.nixlore.dev>
In-Reply-To: <38062@nixpkgs.nixlore.dev>
References: <38062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38062#issuecomment-377339039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38062&attempt_id=5ad8f8ff-e7d6-4780-a307-cb49bdf90a79)

Attempted: ptex

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/fa34lalnw3km8cxjvmaam2k47jlkqzvi-ptex-2.1.33
checking for references to /build in /nix/store/fa34lalnw3km8cxjvmaam2k47jlkqzvi-ptex-2.1.33...
shrinking RPATHs of ELF executables and libraries in /nix/store/shwm75y1gka2isga43fdpwwgym0rqawg-ptex-2.1.33-lib
shrinking /nix/store/shwm75y1gka2isga43fdpwwgym0rqawg-ptex-2.1.33-lib/lib/libPtex.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/shwm75y1gka2isga43fdpwwgym0rqawg-ptex-2.1.33-lib/lib
patching script interpreter paths in /nix/store/shwm75y1gka2isga43fdpwwgym0rqawg-ptex-2.1.33-lib
checking for references to /build in /nix/store/shwm75y1gka2isga43fdpwwgym0rqawg-ptex-2.1.33-lib...
/nix/store/z9fsnw5zzi520340sqk9v00nk2hpilll-ptex-2.1.33-bin
```
