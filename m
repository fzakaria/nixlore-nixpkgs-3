From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxcb: 1.12 -> 1.13
Date: Sun, 23 Sep 2018 13:57:05 +0000
Message-ID: <47219.c423818433@nixpkgs.nixlore.dev>
In-Reply-To: <47219@nixpkgs.nixlore.dev>
References: <47219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47219#issuecomment-423818433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47219&attempt_id=ca769978-8483-4c24-8507-e96bd778b51c)

Attempted: xorg.libxcb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/846b04xzwv09d1yrg11yv9855b36nnjk-libxcb-1.13-man
gzipping man pages under /nix/store/846b04xzwv09d1yrg11yv9855b36nnjk-libxcb-1.13-man/share/man/
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/846b04xzwv09d1yrg11yv9855b36nnjk-libxcb-1.13-man
checking for references to /build in /nix/store/846b04xzwv09d1yrg11yv9855b36nnjk-libxcb-1.13-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/1mq19jamv5a9pk99b5cr1nmchyfgcywn-libxcb-1.13-doc
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1mq19jamv5a9pk99b5cr1nmchyfgcywn-libxcb-1.13-doc
checking for references to /build in /nix/store/1mq19jamv5a9pk99b5cr1nmchyfgcywn-libxcb-1.13-doc...
/nix/store/b7w62g4hc6gra3iv0nl0fbli8jq5glzk-libxcb-1.13
```
