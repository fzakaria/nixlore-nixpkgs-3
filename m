From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gp2c: 0.0.11 -> 0.0.11pl1
Date: Sat, 10 Nov 2018 02:20:14 +0000
Message-ID: <50102.c437550753@nixpkgs.nixlore.dev>
In-Reply-To: <50102@nixpkgs.nixlore.dev>
References: <50102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50102#issuecomment-437550753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50102&attempt_id=786a5d07-9005-4197-808a-9709bc4431d8)

Attempted: gp2c

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z7zh3r7jfyiq2c538nbyc1rpgmqzd7z3-gp2c-0.0.11pl1
shrinking /nix/store/z7zh3r7jfyiq2c538nbyc1rpgmqzd7z3-gp2c-0.0.11pl1/bin/gp2c
gzipping man pages under /nix/store/z7zh3r7jfyiq2c538nbyc1rpgmqzd7z3-gp2c-0.0.11pl1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7zh3r7jfyiq2c538nbyc1rpgmqzd7z3-gp2c-0.0.11pl1/bin
patching script interpreter paths in /nix/store/z7zh3r7jfyiq2c538nbyc1rpgmqzd7z3-gp2c-0.0.11pl1
/nix/store/z7zh3r7jfyiq2c538nbyc1rpgmqzd7z3-gp2c-0.0.11pl1/bin/gp2c-run: interpreter directive changed from "/bin/sh -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/z7zh3r7jfyiq2c538nbyc1rpgmqzd7z3-gp2c-0.0.11pl1...
/nix/store/z7zh3r7jfyiq2c538nbyc1rpgmqzd7z3-gp2c-0.0.11pl1
```
