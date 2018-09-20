From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circleci-cli: 0.1.0 -> 0.1.2307
Date: Thu, 20 Sep 2018 14:27:44 +0000
Message-ID: <46983.c423204220@nixpkgs.nixlore.dev>
In-Reply-To: <46983@nixpkgs.nixlore.dev>
References: <46983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46983#issuecomment-423204220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46983&attempt_id=8ae62453-49b9-4db3-9e4e-b9c701a4a824)

Attempted: circleci-cli

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/azd1zkcczywj6x07pqi24yf7gd23nbgs-circleci-cli-0.1.2307-bin
shrinking /nix/store/azd1zkcczywj6x07pqi24yf7gd23nbgs-circleci-cli-0.1.2307-bin/bin/circleci-cli
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/azd1zkcczywj6x07pqi24yf7gd23nbgs-circleci-cli-0.1.2307-bin/bin
patching script interpreter paths in /nix/store/azd1zkcczywj6x07pqi24yf7gd23nbgs-circleci-cli-0.1.2307-bin
checking for references to /build in /nix/store/azd1zkcczywj6x07pqi24yf7gd23nbgs-circleci-cli-0.1.2307-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/azd1zkcczywj6x07pqi24yf7gd23nbgs-circleci-cli-0.1.2307-bin
```
