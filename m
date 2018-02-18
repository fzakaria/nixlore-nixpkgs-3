From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: fix build with gcc7, incl. libpqxx update
Date: Sun, 18 Feb 2018 16:27:35 +0000
Message-ID: <35125.c366527705@nixpkgs.nixlore.dev>
In-Reply-To: <35125@nixpkgs.nixlore.dev>
References: <35125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35125#issuecomment-366527705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35125&attempt_id=f59162f2-0014-4416-b793-a9d207b773e8)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kc1syk4pg656038lbaij2cs77pmnind1-hydra-2017-11-21
shrinking /nix/store/kc1syk4pg656038lbaij2cs77pmnind1-hydra-2017-11-21/bin/hydra-evaluator
shrinking /nix/store/kc1syk4pg656038lbaij2cs77pmnind1-hydra-2017-11-21/bin/hydra-eval-jobs
shrinking /nix/store/kc1syk4pg656038lbaij2cs77pmnind1-hydra-2017-11-21/bin/hydra-queue-runner
patching script interpreter paths in /nix/store/kc1syk4pg656038lbaij2cs77pmnind1-hydra-2017-11-21
checking for references to /build in /nix/store/kc1syk4pg656038lbaij2cs77pmnind1-hydra-2017-11-21...
finalPhase
build time elapsed:  0m0.494s 0m0.397s 1m17.650s 0m7.217s
```
