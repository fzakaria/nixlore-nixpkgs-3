From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-secret: 0.2.2 -> 0.2.3
Date: Thu, 08 Mar 2018 17:34:15 +0000
Message-ID: <36541.c371562469@nixpkgs.nixlore.dev>
In-Reply-To: <36541@nixpkgs.nixlore.dev>
References: <36541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36541#issuecomment-371562469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36541&attempt_id=e0969502-9072-4027-a674-fe90942d5c83)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/anpa4vd5cz9fzxx91a6vcfq4h15pvfjz-git-secret-0.2.3
gzipping man pages under /nix/store/anpa4vd5cz9fzxx91a6vcfq4h15pvfjz-git-secret-0.2.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/anpa4vd5cz9fzxx91a6vcfq4h15pvfjz-git-secret-0.2.3/bin
patching script interpreter paths in /nix/store/anpa4vd5cz9fzxx91a6vcfq4h15pvfjz-git-secret-0.2.3
/nix/store/anpa4vd5cz9fzxx91a6vcfq4h15pvfjz-git-secret-0.2.3/bin/.git-secret-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/anpa4vd5cz9fzxx91a6vcfq4h15pvfjz-git-secret-0.2.3...
/nix/store/anpa4vd5cz9fzxx91a6vcfq4h15pvfjz-git-secret-0.2.3
```
