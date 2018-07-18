From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: 98 -> 99
Date: Wed, 18 Jul 2018 21:56:17 +0000
Message-ID: <43769.c406086762@nixpkgs.nixlore.dev>
In-Reply-To: <43769@nixpkgs.nixlore.dev>
References: <43769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43769#issuecomment-406086762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43769&attempt_id=f67e0566-7e2d-4ca3-99b3-b96ac44172ae)

Attempted: diffoscope

Partial log (click to expand)
```
make: Leaving directory '/build/diffoscope/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3pjrc5ydb14h05vx2i2i3g0b7kzygyxc-diffoscope-99
gzipping man pages under /nix/store/3pjrc5ydb14h05vx2i2i3g0b7kzygyxc-diffoscope-99/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3pjrc5ydb14h05vx2i2i3g0b7kzygyxc-diffoscope-99/lib  /nix/store/3pjrc5ydb14h05vx2i2i3g0b7kzygyxc-diffoscope-99/bin
patching script interpreter paths in /nix/store/3pjrc5ydb14h05vx2i2i3g0b7kzygyxc-diffoscope-99
checking for references to /build in /nix/store/3pjrc5ydb14h05vx2i2i3g0b7kzygyxc-diffoscope-99...
wrapping `/nix/store/3pjrc5ydb14h05vx2i2i3g0b7kzygyxc-diffoscope-99/bin/diffoscope'...
/nix/store/3pjrc5ydb14h05vx2i2i3g0b7kzygyxc-diffoscope-99
```
