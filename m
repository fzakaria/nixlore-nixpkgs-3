From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.31 -> 1.2.40
Date: Fri, 20 Apr 2018 11:47:24 +0000
Message-ID: <39227.c383071459@nixpkgs.nixlore.dev>
In-Reply-To: <39227@nixpkgs.nixlore.dev>
References: <39227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39227#issuecomment-383071459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39227&attempt_id=e20eeef9-0cc9-47b1-a9b3-d1822eb96bb9)

Attempted: kotlin

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/70wxny0rgpgqv4lyvmq49cm1q38kk3vj-kotlin-1.2.40/lib  /nix/store/70wxny0rgpgqv4lyvmq49cm1q38kk3vj-kotlin-1.2.40/bin
patching script interpreter paths in /nix/store/70wxny0rgpgqv4lyvmq49cm1q38kk3vj-kotlin-1.2.40
/nix/store/70wxny0rgpgqv4lyvmq49cm1q38kk3vj-kotlin-1.2.40/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/70wxny0rgpgqv4lyvmq49cm1q38kk3vj-kotlin-1.2.40/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/70wxny0rgpgqv4lyvmq49cm1q38kk3vj-kotlin-1.2.40/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/70wxny0rgpgqv4lyvmq49cm1q38kk3vj-kotlin-1.2.40/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/70wxny0rgpgqv4lyvmq49cm1q38kk3vj-kotlin-1.2.40/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/70wxny0rgpgqv4lyvmq49cm1q38kk3vj-kotlin-1.2.40
```
