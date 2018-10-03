From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhwaveedit: 1.4.23 -> 1.4.24
Date: Wed, 03 Oct 2018 21:03:49 +0000
Message-ID: <47808.c426802367@nixpkgs.nixlore.dev>
In-Reply-To: <47808@nixpkgs.nixlore.dev>
References: <47808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47808#issuecomment-426802367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47808&attempt_id=d3696410-6874-4adc-9725-eaec1130eb79)

Attempted: mhwaveedit

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sv5b93ngxnr1bmbb088pg8bq8idz1vkc-mhwaveedit-1.4.24
shrinking /nix/store/sv5b93ngxnr1bmbb088pg8bq8idz1vkc-mhwaveedit-1.4.24/bin/.mhwaveedit-wrapped
gzipping man pages under /nix/store/sv5b93ngxnr1bmbb088pg8bq8idz1vkc-mhwaveedit-1.4.24/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sv5b93ngxnr1bmbb088pg8bq8idz1vkc-mhwaveedit-1.4.24/bin
patching script interpreter paths in /nix/store/sv5b93ngxnr1bmbb088pg8bq8idz1vkc-mhwaveedit-1.4.24
checking for references to /build in /nix/store/sv5b93ngxnr1bmbb088pg8bq8idz1vkc-mhwaveedit-1.4.24...
/nix/store/sv5b93ngxnr1bmbb088pg8bq8idz1vkc-mhwaveedit-1.4.24
```
