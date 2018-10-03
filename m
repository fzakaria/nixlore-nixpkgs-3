From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 160 -> 161
Date: Wed, 03 Oct 2018 15:17:44 +0000
Message-ID: <47768.c426676355@nixpkgs.nixlore.dev>
In-Reply-To: <47768@nixpkgs.nixlore.dev>
References: <47768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47768#issuecomment-426676355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47768&attempt_id=80dd1d07-d017-4ca8-99e2-f80f3c537acb)

Attempted: mcelog

Partial log (click to expand)
```
/nix/store/ln3n7929qmfnycqjig77z8jzf5rngcyf-mcelog-161/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/ln3n7929qmfnycqjig77z8jzf5rngcyf-mcelog-161/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/ln3n7929qmfnycqjig77z8jzf5rngcyf-mcelog-161/etc/mcelog/bus-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/ln3n7929qmfnycqjig77z8jzf5rngcyf-mcelog-161/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/ln3n7929qmfnycqjig77z8jzf5rngcyf-mcelog-161/etc/mcelog/page-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/ln3n7929qmfnycqjig77z8jzf5rngcyf-mcelog-161/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/ln3n7929qmfnycqjig77z8jzf5rngcyf-mcelog-161/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ln3n7929qmfnycqjig77z8jzf5rngcyf-mcelog-161...
moving /nix/store/ln3n7929qmfnycqjig77z8jzf5rngcyf-mcelog-161/sbin/* to /nix/store/ln3n7929qmfnycqjig77z8jzf5rngcyf-mcelog-161/bin
/nix/store/ln3n7929qmfnycqjig77z8jzf5rngcyf-mcelog-161
```
