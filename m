From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rt: 4.4.0 -> 4.4.2
Date: Wed, 28 Feb 2018 17:40:02 +0000
Message-ID: <36004.c369319894@nixpkgs.nixlore.dev>
In-Reply-To: <36004@nixpkgs.nixlore.dev>
References: <36004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36004#issuecomment-369319894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36004&attempt_id=b9965816-8876-4d49-b6b0-e7538f10c2e0)

Partial log (click to expand)
```
 'make initialize-database'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cc0nyynsiks7m9ggmkrhmyqvvw9lfgq5-rt-4.4.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cc0nyynsiks7m9ggmkrhmyqvvw9lfgq5-rt-4.4.2/lib  /nix/store/cc0nyynsiks7m9ggmkrhmyqvvw9lfgq5-rt-4.4.2/bin  /nix/store/cc0nyynsiks7m9ggmkrhmyqvvw9lfgq5-rt-4.4.2/sbin
patching script interpreter paths in /nix/store/cc0nyynsiks7m9ggmkrhmyqvvw9lfgq5-rt-4.4.2
/nix/store/cc0nyynsiks7m9ggmkrhmyqvvw9lfgq5-rt-4.4.2/etc/upgrade/upgrade-mysql-schema.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/cc0nyynsiks7m9ggmkrhmyqvvw9lfgq5-rt-4.4.2...
moving /nix/store/cc0nyynsiks7m9ggmkrhmyqvvw9lfgq5-rt-4.4.2/sbin/* to /nix/store/cc0nyynsiks7m9ggmkrhmyqvvw9lfgq5-rt-4.4.2/bin
/nix/store/cc0nyynsiks7m9ggmkrhmyqvvw9lfgq5-rt-4.4.2
```
