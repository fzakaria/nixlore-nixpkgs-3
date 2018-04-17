From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pstoedit: 3.70 -> 3.71
Date: Tue, 17 Apr 2018 04:51:31 +0000
Message-ID: <39040.c381840316@nixpkgs.nixlore.dev>
In-Reply-To: <39040@nixpkgs.nixlore.dev>
References: <39040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39040#issuecomment-381840316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39040&attempt_id=0f41f373-1faf-4f4d-a7f3-2913f2e41d6c)

Attempted: pstoedit

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/awk202rnmhm93h1iq5l4ikhfxvvdc7b5-pstoedit-3.71/lib  /nix/store/awk202rnmhm93h1iq5l4ikhfxvvdc7b5-pstoedit-3.71/bin
patching script interpreter paths in /nix/store/awk202rnmhm93h1iq5l4ikhfxvvdc7b5-pstoedit-3.71
checking for references to /build in /nix/store/awk202rnmhm93h1iq5l4ikhfxvvdc7b5-pstoedit-3.71...
shrinking RPATHs of ELF executables and libraries in /nix/store/ndf0g5npal6kgwwkksvv7ph15bfdfa1i-pstoedit-3.71-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ndf0g5npal6kgwwkksvv7ph15bfdfa1i-pstoedit-3.71-dev/lib
patching script interpreter paths in /nix/store/ndf0g5npal6kgwwkksvv7ph15bfdfa1i-pstoedit-3.71-dev
checking for references to /build in /nix/store/ndf0g5npal6kgwwkksvv7ph15bfdfa1i-pstoedit-3.71-dev...
/nix/store/awk202rnmhm93h1iq5l4ikhfxvvdc7b5-pstoedit-3.71
```
