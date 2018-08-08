From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.51 -> 1.2.60
Date: Wed, 08 Aug 2018 21:28:42 +0000
Message-ID: <44766.c411558502@nixpkgs.nixlore.dev>
In-Reply-To: <44766@nixpkgs.nixlore.dev>
References: <44766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44766#issuecomment-411558502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44766&attempt_id=2e5f5be0-5758-4c7c-a4f1-4389a6dfb86c)

Attempted: kotlin

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ll3vk0cqvlglzcs19nhsmxc8y6xflri9-kotlin-1.2.60/lib  /nix/store/ll3vk0cqvlglzcs19nhsmxc8y6xflri9-kotlin-1.2.60/bin
patching script interpreter paths in /nix/store/ll3vk0cqvlglzcs19nhsmxc8y6xflri9-kotlin-1.2.60
/nix/store/ll3vk0cqvlglzcs19nhsmxc8y6xflri9-kotlin-1.2.60/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/ll3vk0cqvlglzcs19nhsmxc8y6xflri9-kotlin-1.2.60/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/ll3vk0cqvlglzcs19nhsmxc8y6xflri9-kotlin-1.2.60/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/ll3vk0cqvlglzcs19nhsmxc8y6xflri9-kotlin-1.2.60/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/ll3vk0cqvlglzcs19nhsmxc8y6xflri9-kotlin-1.2.60/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/ll3vk0cqvlglzcs19nhsmxc8y6xflri9-kotlin-1.2.60
```
