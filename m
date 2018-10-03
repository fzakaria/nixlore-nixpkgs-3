From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.11.4 -> 3.12.0
Date: Wed, 03 Oct 2018 21:06:58 +0000
Message-ID: <47804.c426803549@nixpkgs.nixlore.dev>
In-Reply-To: <47804@nixpkgs.nixlore.dev>
References: <47804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47804#issuecomment-426803549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47804&attempt_id=485b2d94-1491-4cf9-91a6-05f95f2200fe)

Attempted: facter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gdgm5z0vjdp5igm2wspkzhhb1arbisih-facter-3.12.0
shrinking /nix/store/gdgm5z0vjdp5igm2wspkzhhb1arbisih-facter-3.12.0/lib/libfacter.so.3.12.0
shrinking /nix/store/gdgm5z0vjdp5igm2wspkzhhb1arbisih-facter-3.12.0/bin/facter
gzipping man pages under /nix/store/gdgm5z0vjdp5igm2wspkzhhb1arbisih-facter-3.12.0/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gdgm5z0vjdp5igm2wspkzhhb1arbisih-facter-3.12.0/lib  /nix/store/gdgm5z0vjdp5igm2wspkzhhb1arbisih-facter-3.12.0/bin
patching script interpreter paths in /nix/store/gdgm5z0vjdp5igm2wspkzhhb1arbisih-facter-3.12.0
checking for references to /build in /nix/store/gdgm5z0vjdp5igm2wspkzhhb1arbisih-facter-3.12.0...
/nix/store/gdgm5z0vjdp5igm2wspkzhhb1arbisih-facter-3.12.0
```
