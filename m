From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdp: 1.0.14 -> 1.0.15
Date: Sun, 14 Oct 2018 12:56:17 +0000
Message-ID: <48399.c429624267@nixpkgs.nixlore.dev>
In-Reply-To: <48399@nixpkgs.nixlore.dev>
References: <48399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48399#issuecomment-429624267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48399&attempt_id=4c62e19b-9ecc-4347-8e00-176422e80c73)

Attempted: mdp

Partial log (click to expand)
```
install -m 644 mdp.1 /nix/store/lp6gfca0zqc6vm0xaxmgw5vi1sw188a0-mdp-1.0.15/share/man/man1/mdp.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lp6gfca0zqc6vm0xaxmgw5vi1sw188a0-mdp-1.0.15
shrinking /nix/store/lp6gfca0zqc6vm0xaxmgw5vi1sw188a0-mdp-1.0.15/bin/mdp
gzipping man pages under /nix/store/lp6gfca0zqc6vm0xaxmgw5vi1sw188a0-mdp-1.0.15/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lp6gfca0zqc6vm0xaxmgw5vi1sw188a0-mdp-1.0.15/bin
patching script interpreter paths in /nix/store/lp6gfca0zqc6vm0xaxmgw5vi1sw188a0-mdp-1.0.15
checking for references to /build in /nix/store/lp6gfca0zqc6vm0xaxmgw5vi1sw188a0-mdp-1.0.15...
/nix/store/lp6gfca0zqc6vm0xaxmgw5vi1sw188a0-mdp-1.0.15
```
