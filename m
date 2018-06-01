From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opaline: init at 0.3.1
Date: Fri, 01 Jun 2018 05:45:17 +0000
Message-ID: <41346.c393766493@nixpkgs.nixlore.dev>
In-Reply-To: <41346@nixpkgs.nixlore.dev>
References: <41346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41346#issuecomment-393766493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41346&attempt_id=0dec8284-40a2-4b51-b8e5-6aaffd2cdb95)

Attempted: opaline

Partial log (click to expand)
```
install flags: SHELL=/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash PREFIX=\$\(out\) install
install -m 0755 opaline /nix/store/3rr0g0zd43lw2pg9nxb0p8zipwy2ff11-opaline-0.3.1/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3rr0g0zd43lw2pg9nxb0p8zipwy2ff11-opaline-0.3.1
shrinking /nix/store/3rr0g0zd43lw2pg9nxb0p8zipwy2ff11-opaline-0.3.1/bin/opaline
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3rr0g0zd43lw2pg9nxb0p8zipwy2ff11-opaline-0.3.1/bin
patching script interpreter paths in /nix/store/3rr0g0zd43lw2pg9nxb0p8zipwy2ff11-opaline-0.3.1
checking for references to /build in /nix/store/3rr0g0zd43lw2pg9nxb0p8zipwy2ff11-opaline-0.3.1...
/nix/store/3rr0g0zd43lw2pg9nxb0p8zipwy2ff11-opaline-0.3.1
```
