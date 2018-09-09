From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix.perl-bindings: Fix build in 18.09
Date: Sun, 09 Sep 2018 12:58:54 +0000
Message-ID: <46419.c419714287@nixpkgs.nixlore.dev>
In-Reply-To: <46419@nixpkgs.nixlore.dev>
References: <46419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46419#issuecomment-419714287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46419&attempt_id=33230612-7449-4289-b940-6435e900bc24)

Attempted: hydra

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9p2q9xsa6hzjg2sh50dck5px33lrvryn-hydra-2018-08-07
shrinking /nix/store/9p2q9xsa6hzjg2sh50dck5px33lrvryn-hydra-2018-08-07/bin/hydra-eval-jobs
shrinking /nix/store/9p2q9xsa6hzjg2sh50dck5px33lrvryn-hydra-2018-08-07/bin/hydra-evaluator
shrinking /nix/store/9p2q9xsa6hzjg2sh50dck5px33lrvryn-hydra-2018-08-07/bin/hydra-queue-runner
patching script interpreter paths in /nix/store/9p2q9xsa6hzjg2sh50dck5px33lrvryn-hydra-2018-08-07
checking for references to /build in /nix/store/9p2q9xsa6hzjg2sh50dck5px33lrvryn-hydra-2018-08-07...
finalPhase
build time elapsed:  0m0.736s 0m0.695s 1m45.436s 0m10.303s
```
