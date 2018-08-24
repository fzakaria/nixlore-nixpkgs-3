From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.60 -> 1.2.61
Date: Fri, 24 Aug 2018 10:20:22 +0000
Message-ID: <45565.c415718187@nixpkgs.nixlore.dev>
In-Reply-To: <45565@nixpkgs.nixlore.dev>
References: <45565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45565#issuecomment-415718187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45565&attempt_id=da74a0a8-98f1-4e72-b836-a699c58f1a28)

Attempted: kotlin

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l05nli32yjyw1j6xs18y1h94swcgsna7-kotlin-1.2.61/lib  /nix/store/l05nli32yjyw1j6xs18y1h94swcgsna7-kotlin-1.2.61/bin
patching script interpreter paths in /nix/store/l05nli32yjyw1j6xs18y1h94swcgsna7-kotlin-1.2.61
/nix/store/l05nli32yjyw1j6xs18y1h94swcgsna7-kotlin-1.2.61/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/l05nli32yjyw1j6xs18y1h94swcgsna7-kotlin-1.2.61/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/l05nli32yjyw1j6xs18y1h94swcgsna7-kotlin-1.2.61/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/l05nli32yjyw1j6xs18y1h94swcgsna7-kotlin-1.2.61/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/l05nli32yjyw1j6xs18y1h94swcgsna7-kotlin-1.2.61/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/l05nli32yjyw1j6xs18y1h94swcgsna7-kotlin-1.2.61...
/nix/store/l05nli32yjyw1j6xs18y1h94swcgsna7-kotlin-1.2.61
```
