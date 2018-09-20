From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.6.3 -> 3.7.0
Date: Thu, 20 Sep 2018 21:46:58 +0000
Message-ID: <47062.c423344373@nixpkgs.nixlore.dev>
In-Reply-To: <47062@nixpkgs.nixlore.dev>
References: <47062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47062#issuecomment-423344373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47062&attempt_id=6e7918be-9f0c-4b00-81ca-9784e9ccb352)

Attempted: geos

Partial log (click to expand)
```
make[1]: Leaving directory '/build/geos-3.7.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w533q2hj0qr9qlwylsgf191ix0d24rw6-geos-3.7.0
shrinking /nix/store/w533q2hj0qr9qlwylsgf191ix0d24rw6-geos-3.7.0/lib/libgeos_c.so.1.11.0
shrinking /nix/store/w533q2hj0qr9qlwylsgf191ix0d24rw6-geos-3.7.0/lib/libgeos-3.7.0.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w533q2hj0qr9qlwylsgf191ix0d24rw6-geos-3.7.0/lib  /nix/store/w533q2hj0qr9qlwylsgf191ix0d24rw6-geos-3.7.0/bin
patching script interpreter paths in /nix/store/w533q2hj0qr9qlwylsgf191ix0d24rw6-geos-3.7.0
/nix/store/w533q2hj0qr9qlwylsgf191ix0d24rw6-geos-3.7.0/bin/geos-config: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/w533q2hj0qr9qlwylsgf191ix0d24rw6-geos-3.7.0...
```
