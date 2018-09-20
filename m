From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.61 -> 1.2.70
Date: Thu, 20 Sep 2018 19:21:06 +0000
Message-ID: <47038.c423301976@nixpkgs.nixlore.dev>
In-Reply-To: <47038@nixpkgs.nixlore.dev>
References: <47038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47038#issuecomment-423301976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47038&attempt_id=c6a6aafb-9a42-4b1d-a8a0-a9c5cadfd09c)

Attempted: kotlin

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0w9bhn6anikxxlnyh71f4w2q3wa8rnlb-kotlin-1.2.70/lib  /nix/store/0w9bhn6anikxxlnyh71f4w2q3wa8rnlb-kotlin-1.2.70/bin
patching script interpreter paths in /nix/store/0w9bhn6anikxxlnyh71f4w2q3wa8rnlb-kotlin-1.2.70
/nix/store/0w9bhn6anikxxlnyh71f4w2q3wa8rnlb-kotlin-1.2.70/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0w9bhn6anikxxlnyh71f4w2q3wa8rnlb-kotlin-1.2.70/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0w9bhn6anikxxlnyh71f4w2q3wa8rnlb-kotlin-1.2.70/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0w9bhn6anikxxlnyh71f4w2q3wa8rnlb-kotlin-1.2.70/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0w9bhn6anikxxlnyh71f4w2q3wa8rnlb-kotlin-1.2.70/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/0w9bhn6anikxxlnyh71f4w2q3wa8rnlb-kotlin-1.2.70...
/nix/store/0w9bhn6anikxxlnyh71f4w2q3wa8rnlb-kotlin-1.2.70
```
