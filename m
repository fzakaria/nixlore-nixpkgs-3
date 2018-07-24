From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ecr-credential-helper: init at 0.1.0
Date: Tue, 24 Jul 2018 14:46:53 +0000
Message-ID: <44050.c407433529@nixpkgs.nixlore.dev>
In-Reply-To: <44050@nixpkgs.nixlore.dev>
References: <44050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44050#issuecomment-407433529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44050&attempt_id=c08c50b4-c065-4ad2-9dc6-9631e65a4aca)

Attempted: amazon-ecr-credential-helper

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8g8hwwbfs9m95qylc71grhcfl6lc0cbl-amazon-ecr-credential-helper-0.1.0-bin
shrinking /nix/store/8g8hwwbfs9m95qylc71grhcfl6lc0cbl-amazon-ecr-credential-helper-0.1.0-bin/bin/docker-credential-ecr-login
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8g8hwwbfs9m95qylc71grhcfl6lc0cbl-amazon-ecr-credential-helper-0.1.0-bin/bin
patching script interpreter paths in /nix/store/8g8hwwbfs9m95qylc71grhcfl6lc0cbl-amazon-ecr-credential-helper-0.1.0-bin
checking for references to /build in /nix/store/8g8hwwbfs9m95qylc71grhcfl6lc0cbl-amazon-ecr-credential-helper-0.1.0-bin...
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
/nix/store/8g8hwwbfs9m95qylc71grhcfl6lc0cbl-amazon-ecr-credential-helper-0.1.0-bin
```
