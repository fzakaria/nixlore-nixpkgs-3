From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.27.2 -> 1.28.0
Date: Sat, 23 Jun 2018 11:57:05 +0000
Message-ID: <42425.c399671297@nixpkgs.nixlore.dev>
In-Reply-To: <42425@nixpkgs.nixlore.dev>
References: <42425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42425#issuecomment-399671297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42425&attempt_id=f13ef2e5-fcda-4535-8c98-16435dbc6527)

Attempted: atom

Partial log (click to expand)
```
/nix/store/arswgi8l1hf9wjli6z3z8l8baz5rcdr6-atom-1.28.0/share/atom/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/arswgi8l1hf9wjli6z3z8l8baz5rcdr6-atom-1.28.0/share/atom/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/arswgi8l1hf9wjli6z3z8l8baz5rcdr6-atom-1.28.0/share/atom/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/arswgi8l1hf9wjli6z3z8l8baz5rcdr6-atom-1.28.0/share/atom/resources/app/apm/script/postinstall.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/arswgi8l1hf9wjli6z3z8l8baz5rcdr6-atom-1.28.0/share/atom/resources/app/atom.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/arswgi8l1hf9wjli6z3z8l8baz5rcdr6-atom-1.28.0...
cannot find section .dynamic
file /nix/store/arswgi8l1hf9wjli6z3z8l8baz5rcdr6-atom-1.28.0/share/atom/atom had a PT_GNU_STACK program header, converted
file /nix/store/arswgi8l1hf9wjli6z3z8l8baz5rcdr6-atom-1.28.0/share/atom/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/arswgi8l1hf9wjli6z3z8l8baz5rcdr6-atom-1.28.0
```
