From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRebar3 and buildMix depend less on hex registry
Date: Sat, 21 Apr 2018 21:04:32 +0000
Message-ID: <25655.c383330718@nixpkgs.nixlore.dev>
In-Reply-To: <25655@nixpkgs.nixlore.dev>
References: <25655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25655#issuecomment-383330718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.25655&attempt_id=f4e19983-2265-461e-97b9-6eb4425b90cc)

Attempted: beam.packages.erlang.airbrakify

Partial log (click to expand)
```
  lib/httpoison.ex:66

Generated httpoison app
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s8kflyx9v0hf2yhcilg4z5gwip84kjwb-httpoison-0.8.3
patching script interpreter paths in /nix/store/s8kflyx9v0hf2yhcilg4z5gwip84kjwb-httpoison-0.8.3
checking for references to /build in /nix/store/s8kflyx9v0hf2yhcilg4z5gwip84kjwb-httpoison-0.8.3...
cannot build derivation '/nix/store/cw6l4r6qhrbfgwwsz14h0ask513njmlm-airbrakify-0.0.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/cw6l4r6qhrbfgwwsz14h0ask513njmlm-airbrakify-0.0.1.drv' failed
```
