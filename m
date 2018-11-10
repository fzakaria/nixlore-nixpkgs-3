From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gp2c: 0.0.11 -> 0.0.11pl1
Date: Sat, 10 Nov 2018 02:12:24 +0000
Message-ID: <50102.c437550182@nixpkgs.nixlore.dev>
In-Reply-To: <50102@nixpkgs.nixlore.dev>
References: <50102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50102#issuecomment-437550182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50102&attempt_id=7a5ea2ac-8120-45a0-93b3-4b5ba12bbad3)

Attempted: gp2c

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gp2c-0.0.11pl1.drv-0/gp2c-0.0.11pl1'
make[1]: Leaving directory '/private/tmp/nix-build-gp2c-0.0.11pl1.drv-0/gp2c-0.0.11pl1'
post-installation fixup
gzipping man pages under /nix/store/c28r3zvyr3i6jqm41lsrzz4as9c16br3-gp2c-0.0.11pl1/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c28r3zvyr3i6jqm41lsrzz4as9c16br3-gp2c-0.0.11pl1/bin
patching script interpreter paths in /nix/store/c28r3zvyr3i6jqm41lsrzz4as9c16br3-gp2c-0.0.11pl1
/nix/store/c28r3zvyr3i6jqm41lsrzz4as9c16br3-gp2c-0.0.11pl1/bin/gp2c-run: interpreter directive changed from "/bin/sh -e" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh -e"
/nix/store/c28r3zvyr3i6jqm41lsrzz4as9c16br3-gp2c-0.0.11pl1
```
