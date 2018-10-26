From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: switch to openblas and add test
Date: Fri, 26 Oct 2018 23:49:35 +0000
Message-ID: <49199.c433571455@nixpkgs.nixlore.dev>
In-Reply-To: <49199@nixpkgs.nixlore.dev>
References: <49199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49199#issuecomment-433571455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49199&attempt_id=37a4b94e-8343-4af6-b39a-bbba3c28160d)

Attempted: scalapack

Partial log (click to expand)
```
-- Installing: /nix/store/8zb8xmzirq0bqqlhjslr0g4yykmkwx3f-scalapack-2.0.2/lib/cmake/scalapack-2.0.2/scalapack-targets.cmake
-- Installing: /nix/store/8zb8xmzirq0bqqlhjslr0g4yykmkwx3f-scalapack-2.0.2/lib/cmake/scalapack-2.0.2/scalapack-targets-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8zb8xmzirq0bqqlhjslr0g4yykmkwx3f-scalapack-2.0.2
shrinking /nix/store/8zb8xmzirq0bqqlhjslr0g4yykmkwx3f-scalapack-2.0.2/lib/libscalapack.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8zb8xmzirq0bqqlhjslr0g4yykmkwx3f-scalapack-2.0.2/lib
patching script interpreter paths in /nix/store/8zb8xmzirq0bqqlhjslr0g4yykmkwx3f-scalapack-2.0.2
checking for references to /build in /nix/store/8zb8xmzirq0bqqlhjslr0g4yykmkwx3f-scalapack-2.0.2...
/nix/store/8zb8xmzirq0bqqlhjslr0g4yykmkwx3f-scalapack-2.0.2
```
