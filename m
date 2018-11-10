From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabextract: 1.7 -> 1.9
Date: Sat, 10 Nov 2018 17:41:43 +0000
Message-ID: <50197.c437601810@nixpkgs.nixlore.dev>
In-Reply-To: <50197@nixpkgs.nixlore.dev>
References: <50197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50197#issuecomment-437601810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50197&attempt_id=c894a805-f1bb-4b81-b860-42ca53f8c742)

Attempted: cabextract

Partial log (click to expand)
```
make[1]: Leaving directory '/build/cabextract-1.9'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w898qmg11v4n71h1zww05svm80qnxdwf-cabextract-1.9
shrinking /nix/store/w898qmg11v4n71h1zww05svm80qnxdwf-cabextract-1.9/bin/cabextract
gzipping man pages under /nix/store/w898qmg11v4n71h1zww05svm80qnxdwf-cabextract-1.9/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w898qmg11v4n71h1zww05svm80qnxdwf-cabextract-1.9/bin
patching script interpreter paths in /nix/store/w898qmg11v4n71h1zww05svm80qnxdwf-cabextract-1.9
checking for references to /build in /nix/store/w898qmg11v4n71h1zww05svm80qnxdwf-cabextract-1.9...
/nix/store/w898qmg11v4n71h1zww05svm80qnxdwf-cabextract-1.9
```
