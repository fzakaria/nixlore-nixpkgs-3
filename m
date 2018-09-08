From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: enable and fix tests
Date: Sat, 08 Sep 2018 10:51:18 +0000
Message-ID: <46346.c419632144@nixpkgs.nixlore.dev>
In-Reply-To: <46346@nixpkgs.nixlore.dev>
References: <46346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46346#issuecomment-419632144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46346&attempt_id=85b0dbba-fcb6-4aa6-8fb8-64b8bab31e84)

Attempted: cryptsetup

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpykw5bdl72y3v7mlbqx6vl8m1cq1mzj-cryptsetup-2.0.4-dev/lib
patching script interpreter paths in /nix/store/kpykw5bdl72y3v7mlbqx6vl8m1cq1mzj-cryptsetup-2.0.4-dev
checking for references to /build in /nix/store/kpykw5bdl72y3v7mlbqx6vl8m1cq1mzj-cryptsetup-2.0.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6vy8k1capnkapdsknf30ikl5wipjnwxd-cryptsetup-2.0.4-man
gzipping man pages under /nix/store/6vy8k1capnkapdsknf30ikl5wipjnwxd-cryptsetup-2.0.4-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6vy8k1capnkapdsknf30ikl5wipjnwxd-cryptsetup-2.0.4-man
checking for references to /build in /nix/store/6vy8k1capnkapdsknf30ikl5wipjnwxd-cryptsetup-2.0.4-man...
/nix/store/62mqf3n43h5dqlpj7mgf3n917g8kqgd4-cryptsetup-2.0.4
```
