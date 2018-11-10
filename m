From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.0.4 -> 2.0.5
Date: Sat, 10 Nov 2018 10:40:35 +0000
Message-ID: <50156.c437574680@nixpkgs.nixlore.dev>
In-Reply-To: <50156@nixpkgs.nixlore.dev>
References: <50156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50156#issuecomment-437574680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50156&attempt_id=73dc3a31-9140-4ff1-816b-9ba316b2ea9e)

Attempted: cryptsetup

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lccfjf146lk6mxx5yk3lwvi59k05hjlj-cryptsetup-2.0.5-dev/lib
patching script interpreter paths in /nix/store/lccfjf146lk6mxx5yk3lwvi59k05hjlj-cryptsetup-2.0.5-dev
checking for references to /build in /nix/store/lccfjf146lk6mxx5yk3lwvi59k05hjlj-cryptsetup-2.0.5-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/v52x78qgk7ic0v08r6b3xzj2ma7bymbh-cryptsetup-2.0.5-man
gzipping man pages under /nix/store/v52x78qgk7ic0v08r6b3xzj2ma7bymbh-cryptsetup-2.0.5-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v52x78qgk7ic0v08r6b3xzj2ma7bymbh-cryptsetup-2.0.5-man
checking for references to /build in /nix/store/v52x78qgk7ic0v08r6b3xzj2ma7bymbh-cryptsetup-2.0.5-man...
/nix/store/yhsji3v6wr11n16pnyck1qf646bg5h1z-cryptsetup-2.0.5
```
