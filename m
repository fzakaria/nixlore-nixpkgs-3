From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: 3.4.0 -> 4.0.0
Date: Thu, 17 May 2018 23:22:10 +0000
Message-ID: <40651.c390043717@nixpkgs.nixlore.dev>
In-Reply-To: <40651@nixpkgs.nixlore.dev>
References: <40651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40651#issuecomment-390043717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40651&attempt_id=473498b0-1c22-476a-b09d-9a06a8bd9b1e)

Attempted: neofetch

Partial log (click to expand)
```
install flags: install PREFIX=\$\(out\) SYSCONFDIR=\$\(out\)/etc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fq136qdh72f3jfngacnq6q97kjn3p8qm-neofetch-4.0.0
gzipping man pages under /nix/store/fq136qdh72f3jfngacnq6q97kjn3p8qm-neofetch-4.0.0/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fq136qdh72f3jfngacnq6q97kjn3p8qm-neofetch-4.0.0/bin
patching script interpreter paths in /nix/store/fq136qdh72f3jfngacnq6q97kjn3p8qm-neofetch-4.0.0
/nix/store/fq136qdh72f3jfngacnq6q97kjn3p8qm-neofetch-4.0.0/bin/neofetch: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/fq136qdh72f3jfngacnq6q97kjn3p8qm-neofetch-4.0.0...
/nix/store/fq136qdh72f3jfngacnq6q97kjn3p8qm-neofetch-4.0.0
```
