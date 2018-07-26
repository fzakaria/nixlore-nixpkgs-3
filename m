From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-connect: Init at 0.89
Date: Thu, 26 Jul 2018 21:06:48 +0000
Message-ID: <43976.c408235429@nixpkgs.nixlore.dev>
In-Reply-To: <43976@nixpkgs.nixlore.dev>
References: <43976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43976#issuecomment-408235429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43976&attempt_id=7c21af91-fc79-4956-8852-4f6175e3a029)

Attempted: sieve-connect

Partial log (click to expand)
```
pod2man -n "sieve-connect" -c '' -d "`cat datefile`" -r "`cat versionfile`" "sieve-connect.pl" >"sieve-connect.1"
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r3130s616gha3igf60n239mx3jiwq7q5-sieve-connect-0.89
gzipping man pages under /nix/store/r3130s616gha3igf60n239mx3jiwq7q5-sieve-connect-0.89/share/man/
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3130s616gha3igf60n239mx3jiwq7q5-sieve-connect-0.89/bin
patching script interpreter paths in /nix/store/r3130s616gha3igf60n239mx3jiwq7q5-sieve-connect-0.89
checking for references to /build in /nix/store/r3130s616gha3igf60n239mx3jiwq7q5-sieve-connect-0.89...
/nix/store/r3130s616gha3igf60n239mx3jiwq7q5-sieve-connect-0.89
```
