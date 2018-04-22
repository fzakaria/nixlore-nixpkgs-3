From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: fix run-time dependencies after latest CPAN update.
Date: Sun, 22 Apr 2018 11:59:59 +0000
Message-ID: <39314.c383376367@nixpkgs.nixlore.dev>
In-Reply-To: <39314@nixpkgs.nixlore.dev>
References: <39314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39314#issuecomment-383376367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39314&attempt_id=2cb1706f-2b4f-4799-95c2-488a2604aad2)

Attempted: hydra

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v66ki58nwknrymrbhpa7jd6lmg1niks0-hydra-2017-11-21
shrinking /nix/store/v66ki58nwknrymrbhpa7jd6lmg1niks0-hydra-2017-11-21/bin/hydra-evaluator
shrinking /nix/store/v66ki58nwknrymrbhpa7jd6lmg1niks0-hydra-2017-11-21/bin/hydra-eval-jobs
shrinking /nix/store/v66ki58nwknrymrbhpa7jd6lmg1niks0-hydra-2017-11-21/bin/hydra-queue-runner
patching script interpreter paths in /nix/store/v66ki58nwknrymrbhpa7jd6lmg1niks0-hydra-2017-11-21
checking for references to /build in /nix/store/v66ki58nwknrymrbhpa7jd6lmg1niks0-hydra-2017-11-21...
finalPhase
build time elapsed:  0m0.521s 0m0.497s 1m18.847s 0m8.108s
```
