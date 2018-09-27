From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom, atom-beta: 1.30.0 -> 1.31.0, 1.31.0-beta0 -> 1.32.0-beta0
Date: Thu, 27 Sep 2018 10:23:09 +0000
Message-ID: <47417.c425039070@nixpkgs.nixlore.dev>
In-Reply-To: <47417@nixpkgs.nixlore.dev>
References: <47417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47417#issuecomment-425039070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47417&attempt_id=1ec1e25f-832b-4b1d-a73e-2bcdab61cce4)

Attempted: atom, atom-beta

Partial log (click to expand)
```
/nix/store/ba16w449ik8s7vhfifx64zaw2sngk923-atom-beta-1.32.0-beta0/share/atom-beta/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/ba16w449ik8s7vhfifx64zaw2sngk923-atom-beta-1.32.0-beta0/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/ba16w449ik8s7vhfifx64zaw2sngk923-atom-beta-1.32.0-beta0/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/ba16w449ik8s7vhfifx64zaw2sngk923-atom-beta-1.32.0-beta0/bin/.atom-beta-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ba16w449ik8s7vhfifx64zaw2sngk923-atom-beta-1.32.0-beta0...
cannot find section .dynamic
file /nix/store/ba16w449ik8s7vhfifx64zaw2sngk923-atom-beta-1.32.0-beta0/share/atom-beta/atom had a PT_GNU_STACK program header, converted
file /nix/store/ba16w449ik8s7vhfifx64zaw2sngk923-atom-beta-1.32.0-beta0/share/atom-beta/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/438n9rry7bf4vz4z686k0zpgn05f407x-atom-1.31.0
/nix/store/ba16w449ik8s7vhfifx64zaw2sngk923-atom-beta-1.32.0-beta0
```
