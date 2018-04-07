From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balsa: init at 2.5.5
Date: Sat, 07 Apr 2018 11:44:52 +0000
Message-ID: <38546.c379463551@nixpkgs.nixlore.dev>
In-Reply-To: <38546@nixpkgs.nixlore.dev>
References: <38546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38546#issuecomment-379463551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38546&attempt_id=75bd8315-9ec6-4593-85b9-de133faf9f2d)

Attempted: balsa

Partial log (click to expand)
```
Wrapping program /nix/store/q03g20b98acmj45hiry8b45h1ad5rcrk-balsa-2.5.5/bin/balsa-ab
Wrapping program /nix/store/q03g20b98acmj45hiry8b45h1ad5rcrk-balsa-2.5.5/bin/balsa
shrinking RPATHs of ELF executables and libraries in /nix/store/q03g20b98acmj45hiry8b45h1ad5rcrk-balsa-2.5.5
shrinking /nix/store/q03g20b98acmj45hiry8b45h1ad5rcrk-balsa-2.5.5/bin/.balsa-ab-wrapped
shrinking /nix/store/q03g20b98acmj45hiry8b45h1ad5rcrk-balsa-2.5.5/bin/.balsa-wrapped
gzipping man pages under /nix/store/q03g20b98acmj45hiry8b45h1ad5rcrk-balsa-2.5.5/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q03g20b98acmj45hiry8b45h1ad5rcrk-balsa-2.5.5/bin
patching script interpreter paths in /nix/store/q03g20b98acmj45hiry8b45h1ad5rcrk-balsa-2.5.5
checking for references to /tmp/nix-build-balsa-2.5.5.drv-0 in /nix/store/q03g20b98acmj45hiry8b45h1ad5rcrk-balsa-2.5.5...
```
