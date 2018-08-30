From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.3.0 -> 1.4.2
Date: Thu, 30 Aug 2018 19:19:18 +0000
Message-ID: <45803.c417436311@nixpkgs.nixlore.dev>
In-Reply-To: <45803@nixpkgs.nixlore.dev>
References: <45803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45803#issuecomment-417436311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45803&attempt_id=9165d8a9-b478-446c-8b80-c21849730a1e)

Attempted: pspg

Partial log (click to expand)
```
install flags: SHELL=/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash PREFIX=/nix/store/xxzwypcjgvh5qzz8v5ygn8q2i58i1jx5-pspg-1.4.2 PKG_CONFIG=/nix/store/dj3sdmwgfqbnn09bdf6spzw5p58ck0jq-pkg-config-0.29.2/bin/pkg-config install
tools/install.sh bin pspg "/nix/store/xxzwypcjgvh5qzz8v5ygn8q2i58i1jx5-pspg-1.4.2/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xxzwypcjgvh5qzz8v5ygn8q2i58i1jx5-pspg-1.4.2
shrinking /nix/store/xxzwypcjgvh5qzz8v5ygn8q2i58i1jx5-pspg-1.4.2/bin/pspg
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xxzwypcjgvh5qzz8v5ygn8q2i58i1jx5-pspg-1.4.2/bin
patching script interpreter paths in /nix/store/xxzwypcjgvh5qzz8v5ygn8q2i58i1jx5-pspg-1.4.2
checking for references to /build in /nix/store/xxzwypcjgvh5qzz8v5ygn8q2i58i1jx5-pspg-1.4.2...
/nix/store/xxzwypcjgvh5qzz8v5ygn8q2i58i1jx5-pspg-1.4.2
```
