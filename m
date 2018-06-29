From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom, atom-beta: fixed #42730
Date: Fri, 29 Jun 2018 13:43:47 +0000
Message-ID: <42769.c401358329@nixpkgs.nixlore.dev>
In-Reply-To: <42769@nixpkgs.nixlore.dev>
References: <42769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42769#issuecomment-401358329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42769&attempt_id=eeaa846f-ea07-4e30-b14f-7a983c705bf5)

Attempted: atom, atom-beta

Partial log (click to expand)
```
/nix/store/xcb1a8y3naarfga51yh3ackz1hzf2f6x-atom-1.28.0/share/atom/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/xcb1a8y3naarfga51yh3ackz1hzf2f6x-atom-1.28.0/share/atom/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/xcb1a8y3naarfga51yh3ackz1hzf2f6x-atom-1.28.0/share/atom/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/xcb1a8y3naarfga51yh3ackz1hzf2f6x-atom-1.28.0/bin/.atom-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/xcb1a8y3naarfga51yh3ackz1hzf2f6x-atom-1.28.0...
cannot find section .dynamic
file /nix/store/xcb1a8y3naarfga51yh3ackz1hzf2f6x-atom-1.28.0/share/atom/atom had a PT_GNU_STACK program header, converted
file /nix/store/xcb1a8y3naarfga51yh3ackz1hzf2f6x-atom-1.28.0/share/atom/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/xcb1a8y3naarfga51yh3ackz1hzf2f6x-atom-1.28.0
/nix/store/yxi3ynllf5cvjh61cmb1gad98q6ky2vi-atom-beta-1.29.0-beta0
```
