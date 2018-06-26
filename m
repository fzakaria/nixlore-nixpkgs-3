From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom, atom-beta: nicer fix for #42618
Date: Tue, 26 Jun 2018 19:33:57 +0000
Message-ID: <42628.c400435754@nixpkgs.nixlore.dev>
In-Reply-To: <42628@nixpkgs.nixlore.dev>
References: <42628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42628#issuecomment-400435754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42628&attempt_id=a637e607-dc95-4fab-b39c-0ebdba722f9f)

Attempted: atom, atom-beta

Partial log (click to expand)
```
/nix/store/ijbqaiq6m18qv5qxv2cdlaa784flrsbs-atom-beta-1.29.0-beta0/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/ijbqaiq6m18qv5qxv2cdlaa784flrsbs-atom-beta-1.29.0-beta0/share/atom-beta/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/ijbqaiq6m18qv5qxv2cdlaa784flrsbs-atom-beta-1.29.0-beta0/share/atom-beta/resources/app/apm/script/postinstall.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/ijbqaiq6m18qv5qxv2cdlaa784flrsbs-atom-beta-1.29.0-beta0/share/atom-beta/resources/app/atom.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ijbqaiq6m18qv5qxv2cdlaa784flrsbs-atom-beta-1.29.0-beta0...
cannot find section .dynamic
file /nix/store/ijbqaiq6m18qv5qxv2cdlaa784flrsbs-atom-beta-1.29.0-beta0/share/atom-beta/atom had a PT_GNU_STACK program header, converted
file /nix/store/ijbqaiq6m18qv5qxv2cdlaa784flrsbs-atom-beta-1.29.0-beta0/share/atom-beta/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/hcmsbkd1bj6y7047d8485sv00wpxiy5l-atom-1.28.0
/nix/store/ijbqaiq6m18qv5qxv2cdlaa784flrsbs-atom-beta-1.29.0-beta0
```
