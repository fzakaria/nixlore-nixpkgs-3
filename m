From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.37 -> 0.38
Date: Wed, 08 Aug 2018 08:58:08 +0000
Message-ID: <44688.c411336790@nixpkgs.nixlore.dev>
In-Reply-To: <44688@nixpkgs.nixlore.dev>
References: <44688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44688#issuecomment-411336790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44688&attempt_id=22bc4b4f-749d-4fd7-a229-0c9ba40c233a)

Attempted: spectre-meltdown-checker

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0vjv73m697s9zdrg27b5fp56z8090gnr-spectre-meltdown-checker-0.38
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0vjv73m697s9zdrg27b5fp56z8090gnr-spectre-meltdown-checker-0.38/bin
patching script interpreter paths in /nix/store/0vjv73m697s9zdrg27b5fp56z8090gnr-spectre-meltdown-checker-0.38
/nix/store/0vjv73m697s9zdrg27b5fp56z8090gnr-spectre-meltdown-checker-0.38/bin/.spectre-meltdown-checker-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0vjv73m697s9zdrg27b5fp56z8090gnr-spectre-meltdown-checker-0.38...
/nix/store/0vjv73m697s9zdrg27b5fp56z8090gnr-spectre-meltdown-checker-0.38
```
