From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.70 -> 1.2.71
Date: Wed, 03 Oct 2018 17:36:40 +0000
Message-ID: <47782.c426728059@nixpkgs.nixlore.dev>
In-Reply-To: <47782@nixpkgs.nixlore.dev>
References: <47782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47782#issuecomment-426728059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47782&attempt_id=dc620805-ce28-4c1e-99df-aad217e57ade)

Attempted: kotlin

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2wmsxlf9kl0vyzn9s33r1ir904ilfppd-kotlin-1.2.71/lib  /nix/store/2wmsxlf9kl0vyzn9s33r1ir904ilfppd-kotlin-1.2.71/bin
patching script interpreter paths in /nix/store/2wmsxlf9kl0vyzn9s33r1ir904ilfppd-kotlin-1.2.71
/nix/store/2wmsxlf9kl0vyzn9s33r1ir904ilfppd-kotlin-1.2.71/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/2wmsxlf9kl0vyzn9s33r1ir904ilfppd-kotlin-1.2.71/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/2wmsxlf9kl0vyzn9s33r1ir904ilfppd-kotlin-1.2.71/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/2wmsxlf9kl0vyzn9s33r1ir904ilfppd-kotlin-1.2.71/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/2wmsxlf9kl0vyzn9s33r1ir904ilfppd-kotlin-1.2.71/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/2wmsxlf9kl0vyzn9s33r1ir904ilfppd-kotlin-1.2.71
```
