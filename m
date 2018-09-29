From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: fix clang build
Date: Sat, 29 Sep 2018 21:49:35 +0000
Message-ID: <47541.c425677748@nixpkgs.nixlore.dev>
In-Reply-To: <47541@nixpkgs.nixlore.dev>
References: <47541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47541#issuecomment-425677748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47541&attempt_id=ef419ea7-e2dc-4e0e-b086-1eb45643bbe4)

Attempted: mosh

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/admyw00h6m9x5x6w70bjshqfw0bjw3b9-mosh-1.3.2
shrinking /nix/store/admyw00h6m9x5x6w70bjshqfw0bjw3b9-mosh-1.3.2/bin/mosh-client
shrinking /nix/store/admyw00h6m9x5x6w70bjshqfw0bjw3b9-mosh-1.3.2/bin/mosh-server
gzipping man pages under /nix/store/admyw00h6m9x5x6w70bjshqfw0bjw3b9-mosh-1.3.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/admyw00h6m9x5x6w70bjshqfw0bjw3b9-mosh-1.3.2/bin
patching script interpreter paths in /nix/store/admyw00h6m9x5x6w70bjshqfw0bjw3b9-mosh-1.3.2
/nix/store/admyw00h6m9x5x6w70bjshqfw0bjw3b9-mosh-1.3.2/bin/.mosh-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/kdbzhdzm43r58smfx29x3233dagihxp5-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/admyw00h6m9x5x6w70bjshqfw0bjw3b9-mosh-1.3.2...
```
