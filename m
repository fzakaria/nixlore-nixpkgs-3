From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: fix build with gcc7, incl. libpqxx update
Date: Fri, 23 Feb 2018 16:25:43 +0000
Message-ID: <35125.c368059441@nixpkgs.nixlore.dev>
In-Reply-To: <35125@nixpkgs.nixlore.dev>
References: <35125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35125#issuecomment-368059441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35125&attempt_id=edc16b98-ad0f-4270-8ffd-5b57732ae50e)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s11a0jjg83zwypyja7ha5h2d6j25y1p6-hydra-2017-11-21
shrinking /nix/store/s11a0jjg83zwypyja7ha5h2d6j25y1p6-hydra-2017-11-21/bin/hydra-queue-runner
shrinking /nix/store/s11a0jjg83zwypyja7ha5h2d6j25y1p6-hydra-2017-11-21/bin/hydra-evaluator
shrinking /nix/store/s11a0jjg83zwypyja7ha5h2d6j25y1p6-hydra-2017-11-21/bin/hydra-eval-jobs
patching script interpreter paths in /nix/store/s11a0jjg83zwypyja7ha5h2d6j25y1p6-hydra-2017-11-21
checking for references to /tmp/nix-build-hydra-2017-11-21.drv-0 in /nix/store/s11a0jjg83zwypyja7ha5h2d6j25y1p6-hydra-2017-11-21...
finalPhase
build time elapsed:  0m1.231s 0m1.008s 1m49.244s 0m17.441s
/nix/store/s11a0jjg83zwypyja7ha5h2d6j25y1p6-hydra-2017-11-21
```
