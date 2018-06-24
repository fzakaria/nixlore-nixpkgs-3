From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 4.0.2 -> 5.0.0
Date: Sun, 24 Jun 2018 03:08:33 +0000
Message-ID: <42477.c399725319@nixpkgs.nixlore.dev>
In-Reply-To: <42477@nixpkgs.nixlore.dev>
References: <42477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42477#issuecomment-399725319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42477&attempt_id=d695c6e1-7e2c-4104-a0ce-f3c8b60af40f)

Attempted: neofetch

Partial log (click to expand)
```
install flags: PREFIX=\$\(out\) SYSCONFDIR=\$\(out\)/etc install
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s43pf19xk5iimnmddlwya810k9ah543v-neofetch-5.0.0
gzipping man pages under /nix/store/s43pf19xk5iimnmddlwya810k9ah543v-neofetch-5.0.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s43pf19xk5iimnmddlwya810k9ah543v-neofetch-5.0.0/bin
patching script interpreter paths in /nix/store/s43pf19xk5iimnmddlwya810k9ah543v-neofetch-5.0.0
/nix/store/s43pf19xk5iimnmddlwya810k9ah543v-neofetch-5.0.0/bin/neofetch: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/s43pf19xk5iimnmddlwya810k9ah543v-neofetch-5.0.0...
/nix/store/s43pf19xk5iimnmddlwya810k9ah543v-neofetch-5.0.0
```
