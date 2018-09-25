From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci-cli: 0.1.2307 -> 0.1.2569
Date: Tue, 25 Sep 2018 16:27:17 +0000
Message-ID: <47347.c424411845@nixpkgs.nixlore.dev>
In-Reply-To: <47347@nixpkgs.nixlore.dev>
References: <47347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47347#issuecomment-424411845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47347&attempt_id=47512267-a945-4173-9d6a-983286003974)

Attempted: circleci-cli

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fiy7n8zvf4xp4074cqjr8dkg4swpjynf-circleci-cli-0.1.2569-bin
shrinking /nix/store/fiy7n8zvf4xp4074cqjr8dkg4swpjynf-circleci-cli-0.1.2569-bin/bin/circleci-cli
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fiy7n8zvf4xp4074cqjr8dkg4swpjynf-circleci-cli-0.1.2569-bin/bin
patching script interpreter paths in /nix/store/fiy7n8zvf4xp4074cqjr8dkg4swpjynf-circleci-cli-0.1.2569-bin
checking for references to /build in /nix/store/fiy7n8zvf4xp4074cqjr8dkg4swpjynf-circleci-cli-0.1.2569-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/fiy7n8zvf4xp4074cqjr8dkg4swpjynf-circleci-cli-0.1.2569-bin
```
