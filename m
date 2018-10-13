From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.11.1 -> 1.12.0
Date: Sat, 13 Oct 2018 10:07:31 +0000
Message-ID: <48129.c429527991@nixpkgs.nixlore.dev>
In-Reply-To: <48129@nixpkgs.nixlore.dev>
References: <48129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48129#issuecomment-429527991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48129&attempt_id=33a27f67-5a47-4829-8959-b7970ad3aee4)

Attempted: mutt, sylpheed

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y2ilh2682cv97y9x5xjliqixskv553v1-sylpheed-3.7.0
shrinking /nix/store/y2ilh2682cv97y9x5xjliqixskv553v1-sylpheed-3.7.0/lib/libsylph-0.so.1.3.0
shrinking /nix/store/y2ilh2682cv97y9x5xjliqixskv553v1-sylpheed-3.7.0/lib/libsylpheed-plugin-0.so.1.3.0
shrinking /nix/store/y2ilh2682cv97y9x5xjliqixskv553v1-sylpheed-3.7.0/bin/sylpheed
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y2ilh2682cv97y9x5xjliqixskv553v1-sylpheed-3.7.0/lib  /nix/store/y2ilh2682cv97y9x5xjliqixskv553v1-sylpheed-3.7.0/bin
patching script interpreter paths in /nix/store/y2ilh2682cv97y9x5xjliqixskv553v1-sylpheed-3.7.0
checking for references to /build in /nix/store/y2ilh2682cv97y9x5xjliqixskv553v1-sylpheed-3.7.0...
/nix/store/j6nnv8bkvcvbnrr9fbq2ign39gwjq5jb-mutt-1.10.1
/nix/store/y2ilh2682cv97y9x5xjliqixskv553v1-sylpheed-3.7.0
```
