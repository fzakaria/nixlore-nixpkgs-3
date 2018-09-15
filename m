From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: unpin ghc (use 8.4.x) version
Date: Sat, 15 Sep 2018 17:33:50 +0000
Message-ID: <46707.c421604477@nixpkgs.nixlore.dev>
In-Reply-To: <46707@nixpkgs.nixlore.dev>
References: <46707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46707#issuecomment-421604477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46707&attempt_id=89ed5002-c191-4677-a76b-fcfe587c0ea0)

Attempted: hydra

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x97z2j10lfh7i47gixl10alfaw1cz6hy-hydra-2018-08-07
shrinking /nix/store/x97z2j10lfh7i47gixl10alfaw1cz6hy-hydra-2018-08-07/bin/hydra-eval-jobs
shrinking /nix/store/x97z2j10lfh7i47gixl10alfaw1cz6hy-hydra-2018-08-07/bin/hydra-evaluator
shrinking /nix/store/x97z2j10lfh7i47gixl10alfaw1cz6hy-hydra-2018-08-07/bin/hydra-queue-runner
patching script interpreter paths in /nix/store/x97z2j10lfh7i47gixl10alfaw1cz6hy-hydra-2018-08-07
checking for references to /build in /nix/store/x97z2j10lfh7i47gixl10alfaw1cz6hy-hydra-2018-08-07...
finalPhase
build time elapsed:  0m0.699s 0m0.722s 1m45.331s 0m10.428s
```
