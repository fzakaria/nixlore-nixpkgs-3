From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: 0.97.3 -> 1.00.0
Date: Tue, 07 Aug 2018 06:37:12 +0000
Message-ID: <44592.c410949742@nixpkgs.nixlore.dev>
In-Reply-To: <44592@nixpkgs.nixlore.dev>
References: <44592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44592#issuecomment-410949742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44592&attempt_id=af65d56d-af25-4fd3-82f4-a4c0510aab3c)

Attempted: vkquake

Partial log (click to expand)
```
install flags: SHELL=/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash prefix=\$\(out\) bindir=\$\(out\)/bin install
install /build/source/Quake/vkquake /nix/store/w2qc5pk4v6yqfac0pb26ab4k4ipagy6w-vkquake-1.00.0/bin/vkquake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w2qc5pk4v6yqfac0pb26ab4k4ipagy6w-vkquake-1.00.0
shrinking /nix/store/w2qc5pk4v6yqfac0pb26ab4k4ipagy6w-vkquake-1.00.0/bin/vkquake
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2qc5pk4v6yqfac0pb26ab4k4ipagy6w-vkquake-1.00.0/bin
patching script interpreter paths in /nix/store/w2qc5pk4v6yqfac0pb26ab4k4ipagy6w-vkquake-1.00.0
checking for references to /build in /nix/store/w2qc5pk4v6yqfac0pb26ab4k4ipagy6w-vkquake-1.00.0...
/nix/store/w2qc5pk4v6yqfac0pb26ab4k4ipagy6w-vkquake-1.00.0
```
