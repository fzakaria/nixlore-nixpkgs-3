From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] any-nix-shell: init at 1.1.0
Date: Mon, 08 Oct 2018 18:46:02 +0000
Message-ID: <46743.c427940290@nixpkgs.nixlore.dev>
In-Reply-To: <46743@nixpkgs.nixlore.dev>
References: <46743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46743#issuecomment-427940290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46743&attempt_id=34c94f39-2a22-4a43-bb4e-84ff41527cfa)

Attempted: any-nix-shell

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jhkqxn90kgsi5kdaip8rpkw7zyhr503k-any-nix-shell-1.1.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jhkqxn90kgsi5kdaip8rpkw7zyhr503k-any-nix-shell-1.1.0/bin
patching script interpreter paths in /nix/store/jhkqxn90kgsi5kdaip8rpkw7zyhr503k-any-nix-shell-1.1.0
/nix/store/jhkqxn90kgsi5kdaip8rpkw7zyhr503k-any-nix-shell-1.1.0/bin/nix-shell-info: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/jhkqxn90kgsi5kdaip8rpkw7zyhr503k-any-nix-shell-1.1.0/bin/.any-nix-run-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/jhkqxn90kgsi5kdaip8rpkw7zyhr503k-any-nix-shell-1.1.0/bin/.any-nix-shell-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/jhkqxn90kgsi5kdaip8rpkw7zyhr503k-any-nix-shell-1.1.0/bin/.any-nix-shell-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jhkqxn90kgsi5kdaip8rpkw7zyhr503k-any-nix-shell-1.1.0...
/nix/store/jhkqxn90kgsi5kdaip8rpkw7zyhr503k-any-nix-shell-1.1.0
```
