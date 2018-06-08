From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.2.3 -> 6.2.4
Date: Fri, 08 Jun 2018 22:55:19 +0000
Message-ID: <41547.c395913985@nixpkgs.nixlore.dev>
In-Reply-To: <41547@nixpkgs.nixlore.dev>
References: <41547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41547#issuecomment-395913985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41547&attempt_id=d707ce59-17ff-42de-8f8d-f0b8f5fda7d0)

Attempted: hydra

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4ldnp3vv6ls8n1xmwgrw7b4icarbrk0z-hydra-2017-11-21
shrinking /nix/store/4ldnp3vv6ls8n1xmwgrw7b4icarbrk0z-hydra-2017-11-21/bin/hydra-eval-jobs
shrinking /nix/store/4ldnp3vv6ls8n1xmwgrw7b4icarbrk0z-hydra-2017-11-21/bin/hydra-evaluator
shrinking /nix/store/4ldnp3vv6ls8n1xmwgrw7b4icarbrk0z-hydra-2017-11-21/bin/hydra-queue-runner
patching script interpreter paths in /nix/store/4ldnp3vv6ls8n1xmwgrw7b4icarbrk0z-hydra-2017-11-21
checking for references to /build in /nix/store/4ldnp3vv6ls8n1xmwgrw7b4icarbrk0z-hydra-2017-11-21...
finalPhase
build time elapsed:  0m0.591s 0m0.539s 1m35.762s 0m9.385s
```
