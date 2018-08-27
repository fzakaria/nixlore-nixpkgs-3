From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 19:27:59 +0000
Message-ID: <45679.c416340113@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416340113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45679&attempt_id=dff730a5-a3a7-4441-8752-aa1877143fb5)

Attempted: boost162

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./tools/build/src/engine/boehm_gc/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./tools/build/src/engine/boehm_gc/config.guess
configuring
fixing libtool script ./tools/build/src/engine/boehm_gc/ltmain.sh
configure flags: --prefix=/nix/store/n69y2mnzwpjiyqvr0fd3gibxfnqi7als-boost-1.62.0 --includedir=\$\(dev\)/include --libdir=\$\(out\)/lib --without-python --with-icu=/nix/store/bj6ls909mrdvak0m35ababhs040a37i3-icu4c-59.1-dev
error: unrecognized option: --without-python
Try `./bootstrap.sh --help' for more information.
builder for '/nix/store/qi3l4pjn9asicv48w9q2rgwyja1wrv9b-boost-1.62.0.drv' failed with exit code 1
error: build of '/nix/store/qi3l4pjn9asicv48w9q2rgwyja1wrv9b-boost-1.62.0.drv' failed
```
