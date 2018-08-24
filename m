From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.60 -> 1.2.61
Date: Fri, 24 Aug 2018 10:20:16 +0000
Message-ID: <45565.c415718167@nixpkgs.nixlore.dev>
In-Reply-To: <45565@nixpkgs.nixlore.dev>
References: <45565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45565#issuecomment-415718167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45565&attempt_id=68ee931c-c616-4728-9580-3fff1dd7b374)

Attempted: kotlin

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n5s5156mb9ky9an2r4593xlmymfn6wb4-kotlin-1.2.61/lib  /nix/store/n5s5156mb9ky9an2r4593xlmymfn6wb4-kotlin-1.2.61/bin
patching script interpreter paths in /nix/store/n5s5156mb9ky9an2r4593xlmymfn6wb4-kotlin-1.2.61
/nix/store/n5s5156mb9ky9an2r4593xlmymfn6wb4-kotlin-1.2.61/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/bash"
/nix/store/n5s5156mb9ky9an2r4593xlmymfn6wb4-kotlin-1.2.61/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/bash"
/nix/store/n5s5156mb9ky9an2r4593xlmymfn6wb4-kotlin-1.2.61/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/bash"
/nix/store/n5s5156mb9ky9an2r4593xlmymfn6wb4-kotlin-1.2.61/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/bash"
/nix/store/n5s5156mb9ky9an2r4593xlmymfn6wb4-kotlin-1.2.61/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dmgydn3x7ayd7rpfdqw8nrw0z93w549d-bash-4.4-p23/bin/bash"
/nix/store/n5s5156mb9ky9an2r4593xlmymfn6wb4-kotlin-1.2.61
```
