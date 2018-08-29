From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom, atom-beta: 1.29.0 -> 1.30.0, 1.30.0-beta1 -> 1.31.0-beta0
Date: Wed, 29 Aug 2018 07:24:23 +0000
Message-ID: <45733.c416852513@nixpkgs.nixlore.dev>
In-Reply-To: <45733@nixpkgs.nixlore.dev>
References: <45733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45733#issuecomment-416852513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45733&attempt_id=1df43f43-baa1-4c6a-a2e8-634b57b267bc)

Attempted: atom, atom-beta

Partial log (click to expand)
```
/nix/store/vqf83dih078pk3l1c4r564r7wkkqidqh-atom-beta-1.31.0-beta0/share/atom-beta/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/vqf83dih078pk3l1c4r564r7wkkqidqh-atom-beta-1.31.0-beta0/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/vqf83dih078pk3l1c4r564r7wkkqidqh-atom-beta-1.31.0-beta0/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/vqf83dih078pk3l1c4r564r7wkkqidqh-atom-beta-1.31.0-beta0/bin/.atom-beta-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/vqf83dih078pk3l1c4r564r7wkkqidqh-atom-beta-1.31.0-beta0...
cannot find section .dynamic
file /nix/store/vqf83dih078pk3l1c4r564r7wkkqidqh-atom-beta-1.31.0-beta0/share/atom-beta/atom had a PT_GNU_STACK program header, converted
file /nix/store/vqf83dih078pk3l1c4r564r7wkkqidqh-atom-beta-1.31.0-beta0/share/atom-beta/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/xsb3c1s94ajkrhmrkqnlak6gpcy5vpgh-atom-1.30.0
/nix/store/vqf83dih078pk3l1c4r564r7wkkqidqh-atom-beta-1.31.0-beta0
```
