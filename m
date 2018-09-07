From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.4 -> 7.6.6
Date: Fri, 07 Sep 2018 09:36:59 +0000
Message-ID: <46253.c419383046@nixpkgs.nixlore.dev>
In-Reply-To: <46253@nixpkgs.nixlore.dev>
References: <46253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46253#issuecomment-419383046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46253&attempt_id=3d2a88c5-fe4c-429f-9e87-cdf2e5bd1211)

Attempted: libatomic_ops

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8kpmpp1f2wxsmanykb1fa3yw3ag1giy6-libatomic_ops-7.6.6-dev
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8kpmpp1f2wxsmanykb1fa3yw3ag1giy6-libatomic_ops-7.6.6-dev/lib
patching script interpreter paths in /nix/store/8kpmpp1f2wxsmanykb1fa3yw3ag1giy6-libatomic_ops-7.6.6-dev
checking for references to /build in /nix/store/8kpmpp1f2wxsmanykb1fa3yw3ag1giy6-libatomic_ops-7.6.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/f74if7flqzlbfcqh63728nmym0929whj-libatomic_ops-7.6.6-doc
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f74if7flqzlbfcqh63728nmym0929whj-libatomic_ops-7.6.6-doc
checking for references to /build in /nix/store/f74if7flqzlbfcqh63728nmym0929whj-libatomic_ops-7.6.6-doc...
/nix/store/8apmwfvsnxsc2rwnvznsmaxikwicrp9i-libatomic_ops-7.6.6
```
