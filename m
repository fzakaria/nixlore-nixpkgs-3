From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom, atom-beta: 1.28.0 -> 1.28.1, 1.29.0-beta0 -> 1.29.0-beta1
Date: Thu, 05 Jul 2018 21:48:50 +0000
Message-ID: <43086.c402862830@nixpkgs.nixlore.dev>
In-Reply-To: <43086@nixpkgs.nixlore.dev>
References: <43086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43086#issuecomment-402862830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43086&attempt_id=d4dfb7e1-7f86-4221-8eb5-4d547233355c)

Attempted: atom, atom-beta

Partial log (click to expand)
```
/nix/store/nssb1c493j4qyid9lsrh790w53vkczkn-atom-beta-1.29.0-beta1/share/atom-beta/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/nssb1c493j4qyid9lsrh790w53vkczkn-atom-beta-1.29.0-beta1/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/nssb1c493j4qyid9lsrh790w53vkczkn-atom-beta-1.29.0-beta1/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/nssb1c493j4qyid9lsrh790w53vkczkn-atom-beta-1.29.0-beta1/bin/.atom-beta-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/nssb1c493j4qyid9lsrh790w53vkczkn-atom-beta-1.29.0-beta1...
cannot find section .dynamic
file /nix/store/nssb1c493j4qyid9lsrh790w53vkczkn-atom-beta-1.29.0-beta1/share/atom-beta/atom had a PT_GNU_STACK program header, converted
file /nix/store/nssb1c493j4qyid9lsrh790w53vkczkn-atom-beta-1.29.0-beta1/share/atom-beta/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/gphchplk00nl6nysnry125pxxxlq5smk-atom-1.28.1
/nix/store/nssb1c493j4qyid9lsrh790w53vkczkn-atom-beta-1.29.0-beta1
```
