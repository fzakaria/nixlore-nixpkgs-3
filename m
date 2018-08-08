From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.51 -> 1.2.60
Date: Wed, 08 Aug 2018 21:28:41 +0000
Message-ID: <44766.c411558496@nixpkgs.nixlore.dev>
In-Reply-To: <44766@nixpkgs.nixlore.dev>
References: <44766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44766#issuecomment-411558496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44766&attempt_id=2a47a926-e45b-4fbb-89a4-b002794d0dae)

Attempted: kotlin

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iwgbahy1d5330a3g23l419a8z5c00ccx-kotlin-1.2.60/lib  /nix/store/iwgbahy1d5330a3g23l419a8z5c00ccx-kotlin-1.2.60/bin
patching script interpreter paths in /nix/store/iwgbahy1d5330a3g23l419a8z5c00ccx-kotlin-1.2.60
/nix/store/iwgbahy1d5330a3g23l419a8z5c00ccx-kotlin-1.2.60/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/iwgbahy1d5330a3g23l419a8z5c00ccx-kotlin-1.2.60/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/iwgbahy1d5330a3g23l419a8z5c00ccx-kotlin-1.2.60/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/iwgbahy1d5330a3g23l419a8z5c00ccx-kotlin-1.2.60/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/iwgbahy1d5330a3g23l419a8z5c00ccx-kotlin-1.2.60/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/iwgbahy1d5330a3g23l419a8z5c00ccx-kotlin-1.2.60...
/nix/store/iwgbahy1d5330a3g23l419a8z5c00ccx-kotlin-1.2.60
```
