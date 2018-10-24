From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: 3.7.0 -> 4.0.0
Date: Wed, 24 Oct 2018 18:44:30 +0000
Message-ID: <49068.c432780926@nixpkgs.nixlore.dev>
In-Reply-To: <49068@nixpkgs.nixlore.dev>
References: <49068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49068#issuecomment-432780926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49068&attempt_id=e3b91c3c-7857-44ac-b928-5d987e5dea50)

Attempted: antibody

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/12r7bz0fx6k7pf3qfxvqbdmbr0naf2wv-antibody-4.0.0-bin
shrinking /nix/store/12r7bz0fx6k7pf3qfxvqbdmbr0naf2wv-antibody-4.0.0-bin/bin/antibody
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/12r7bz0fx6k7pf3qfxvqbdmbr0naf2wv-antibody-4.0.0-bin/bin
patching script interpreter paths in /nix/store/12r7bz0fx6k7pf3qfxvqbdmbr0naf2wv-antibody-4.0.0-bin
checking for references to /build in /nix/store/12r7bz0fx6k7pf3qfxvqbdmbr0naf2wv-antibody-4.0.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/12r7bz0fx6k7pf3qfxvqbdmbr0naf2wv-antibody-4.0.0-bin
```
