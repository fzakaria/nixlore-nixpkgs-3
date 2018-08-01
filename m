From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom, atom-beta: 1.28.2 -> 1.29.0, refactored build script
Date: Wed, 01 Aug 2018 08:41:59 +0000
Message-ID: <44297.c409498632@nixpkgs.nixlore.dev>
In-Reply-To: <44297@nixpkgs.nixlore.dev>
References: <44297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44297#issuecomment-409498632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44297&attempt_id=b7ff7747-bda9-4403-8803-d14019d42880)

Attempted: atom, atom-beta

Partial log (click to expand)
```
/nix/store/6pm6gpzp9a4vi03h8hd22r0fi8ilbsjj-atom-beta-1.30.0-beta1/share/atom-beta/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/6pm6gpzp9a4vi03h8hd22r0fi8ilbsjj-atom-beta-1.30.0-beta1/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/6pm6gpzp9a4vi03h8hd22r0fi8ilbsjj-atom-beta-1.30.0-beta1/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/6pm6gpzp9a4vi03h8hd22r0fi8ilbsjj-atom-beta-1.30.0-beta1/bin/.atom-beta-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/6pm6gpzp9a4vi03h8hd22r0fi8ilbsjj-atom-beta-1.30.0-beta1...
cannot find section .dynamic
file /nix/store/6pm6gpzp9a4vi03h8hd22r0fi8ilbsjj-atom-beta-1.30.0-beta1/share/atom-beta/atom had a PT_GNU_STACK program header, converted
file /nix/store/6pm6gpzp9a4vi03h8hd22r0fi8ilbsjj-atom-beta-1.30.0-beta1/share/atom-beta/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/4g0sg4fjibvr32427ypqjydghcyci48x-atom-1.29.0
/nix/store/6pm6gpzp9a4vi03h8hd22r0fi8ilbsjj-atom-beta-1.30.0-beta1
```
