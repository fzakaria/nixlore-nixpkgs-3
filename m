From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 2017-11-21 -> 2018-08-07
Date: Thu, 09 Aug 2018 21:08:16 +0000
Message-ID: <44841.c411897669@nixpkgs.nixlore.dev>
In-Reply-To: <44841@nixpkgs.nixlore.dev>
References: <44841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44841#issuecomment-411897669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44841&attempt_id=41b89d60-0f75-4e0b-bf5d-5155f97300c1)

Attempted: hydra, nix1

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x21viqrphphy918r96kf2x5p81mgv8ic-hydra-2018-08-07
shrinking /nix/store/x21viqrphphy918r96kf2x5p81mgv8ic-hydra-2018-08-07/bin/hydra-queue-runner
shrinking /nix/store/x21viqrphphy918r96kf2x5p81mgv8ic-hydra-2018-08-07/bin/hydra-eval-jobs
shrinking /nix/store/x21viqrphphy918r96kf2x5p81mgv8ic-hydra-2018-08-07/bin/hydra-evaluator
patching script interpreter paths in /nix/store/x21viqrphphy918r96kf2x5p81mgv8ic-hydra-2018-08-07
checking for references to /build in /nix/store/x21viqrphphy918r96kf2x5p81mgv8ic-hydra-2018-08-07...
finalPhase
build time elapsed:  0m0.684s 0m0.654s 1m36.858s 0m9.504s
```
