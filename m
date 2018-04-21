From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRebar3 and buildMix depend less on hex registry
Date: Sat, 21 Apr 2018 21:09:04 +0000
Message-ID: <25655.c383331346@nixpkgs.nixlore.dev>
In-Reply-To: <25655@nixpkgs.nixlore.dev>
References: <25655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25655#issuecomment-383331346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.25655&attempt_id=fa468e98-feaa-4e26-bc77-021a85d7fd0a)

Attempted: beam.packages.erlang.airbrakify

Partial log (click to expand)
```
  lib/httpoison.ex:66

Generated httpoison app
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yghf8vy3zqlmz7yfx0gcvghr7g4b8bfl-httpoison-0.8.3
patching script interpreter paths in /nix/store/yghf8vy3zqlmz7yfx0gcvghr7g4b8bfl-httpoison-0.8.3
checking for references to /build in /nix/store/yghf8vy3zqlmz7yfx0gcvghr7g4b8bfl-httpoison-0.8.3...
cannot build derivation '/nix/store/pzbx3zjzb9pm0k8fjh96zayz6cbla7g4-airbrakify-0.0.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pzbx3zjzb9pm0k8fjh96zayz6cbla7g4-airbrakify-0.0.1.drv' failed
```
