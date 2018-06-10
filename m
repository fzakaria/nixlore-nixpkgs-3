From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: patchelf ctags binary
Date: Sun, 10 Jun 2018 22:07:33 +0000
Message-ID: <41811.c396085881@nixpkgs.nixlore.dev>
In-Reply-To: <41811@nixpkgs.nixlore.dev>
References: <41811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41811#issuecomment-396085881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41811&attempt_id=a83b71c5-d3ea-4316-ae58-89cc66338453)

Attempted: atom

Partial log (click to expand)
```
/nix/store/qv6pncykspnsg4vprdln85p8cc678sz2-atom-1.27.2/share/atom/resources/app/apm/node_modules/node-gyp/gyp/gyp: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/qv6pncykspnsg4vprdln85p8cc678sz2-atom-1.27.2/share/atom/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/qv6pncykspnsg4vprdln85p8cc678sz2-atom-1.27.2/share/atom/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/qv6pncykspnsg4vprdln85p8cc678sz2-atom-1.27.2/share/atom/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/qv6pncykspnsg4vprdln85p8cc678sz2-atom-1.27.2/bin/.atom-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/qv6pncykspnsg4vprdln85p8cc678sz2-atom-1.27.2...
cannot find section .dynamic
file /nix/store/qv6pncykspnsg4vprdln85p8cc678sz2-atom-1.27.2/share/atom/atom had a PT_GNU_STACK program header, converted
file /nix/store/qv6pncykspnsg4vprdln85p8cc678sz2-atom-1.27.2/share/atom/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/qv6pncykspnsg4vprdln85p8cc678sz2-atom-1.27.2
```
