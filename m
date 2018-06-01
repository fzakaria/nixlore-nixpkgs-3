From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opaline: init at 0.3.1
Date: Fri, 01 Jun 2018 05:44:53 +0000
Message-ID: <41346.c393766408@nixpkgs.nixlore.dev>
In-Reply-To: <41346@nixpkgs.nixlore.dev>
References: <41346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41346#issuecomment-393766408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41346&attempt_id=e244ffd4-dadc-42a6-a4e5-1bf74c6da9d8)

Attempted: opaline

Partial log (click to expand)
```
install flags: SHELL=/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash PREFIX=\$\(out\) install
install -m 0755 opaline /nix/store/sv4ln63gl7blgfjrwm1dq1qmnhhh71fr-opaline-0.3.1/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sv4ln63gl7blgfjrwm1dq1qmnhhh71fr-opaline-0.3.1
shrinking /nix/store/sv4ln63gl7blgfjrwm1dq1qmnhhh71fr-opaline-0.3.1/bin/opaline
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sv4ln63gl7blgfjrwm1dq1qmnhhh71fr-opaline-0.3.1/bin
patching script interpreter paths in /nix/store/sv4ln63gl7blgfjrwm1dq1qmnhhh71fr-opaline-0.3.1
checking for references to /build in /nix/store/sv4ln63gl7blgfjrwm1dq1qmnhhh71fr-opaline-0.3.1...
/nix/store/sv4ln63gl7blgfjrwm1dq1qmnhhh71fr-opaline-0.3.1
```
