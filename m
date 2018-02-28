From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rt: 4.4.0 -> 4.4.2
Date: Wed, 28 Feb 2018 03:55:03 +0000
Message-ID: <36004.c369113421@nixpkgs.nixlore.dev>
In-Reply-To: <36004@nixpkgs.nixlore.dev>
References: <36004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36004#issuecomment-369113421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36004&attempt_id=58d7e24d-2eba-4602-9a1b-afd002bc508b)

Partial log (click to expand)
```
 'make initialize-database'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5n51wrhcy36qriag40rrfz0iq8li887q-rt-4.4.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5n51wrhcy36qriag40rrfz0iq8li887q-rt-4.4.2/lib  /nix/store/5n51wrhcy36qriag40rrfz0iq8li887q-rt-4.4.2/bin  /nix/store/5n51wrhcy36qriag40rrfz0iq8li887q-rt-4.4.2/sbin 
patching script interpreter paths in /nix/store/5n51wrhcy36qriag40rrfz0iq8li887q-rt-4.4.2
/nix/store/5n51wrhcy36qriag40rrfz0iq8li887q-rt-4.4.2/etc/upgrade/upgrade-mysql-schema.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-rt-4.4.2.drv-0 in /nix/store/5n51wrhcy36qriag40rrfz0iq8li887q-rt-4.4.2...
moving /nix/store/5n51wrhcy36qriag40rrfz0iq8li887q-rt-4.4.2/sbin/* to /nix/store/5n51wrhcy36qriag40rrfz0iq8li887q-rt-4.4.2/bin
/nix/store/5n51wrhcy36qriag40rrfz0iq8li887q-rt-4.4.2
```
