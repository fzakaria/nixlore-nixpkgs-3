From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-player-info: 23 -> 24
Date: Fri, 24 Aug 2018 07:57:34 +0000
Message-ID: <45556.c415683121@nixpkgs.nixlore.dev>
In-Reply-To: <45556@nixpkgs.nixlore.dev>
References: <45556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45556#issuecomment-415683121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45556&attempt_id=f5f9f4ee-f33a-4e78-90ea-16a71ffd6e7d)

Attempted: media-player-info

Partial log (click to expand)
```
 /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/mkdir -p '/nix/store/a9gzzcrlz98yz7x4kymvpy4cmrzz7k4i-media-player-info-24/lib/udev/rules.d'
 /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/install -c -m 644 40-usb-media-players.rules '/nix/store/a9gzzcrlz98yz7x4kymvpy4cmrzz7k4i-media-player-info-24/lib/udev/rules.d'
make[1]: Leaving directory '/build/media-player-info-24'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a9gzzcrlz98yz7x4kymvpy4cmrzz7k4i-media-player-info-24
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a9gzzcrlz98yz7x4kymvpy4cmrzz7k4i-media-player-info-24/lib
patching script interpreter paths in /nix/store/a9gzzcrlz98yz7x4kymvpy4cmrzz7k4i-media-player-info-24
checking for references to /build in /nix/store/a9gzzcrlz98yz7x4kymvpy4cmrzz7k4i-media-player-info-24...
/nix/store/a9gzzcrlz98yz7x4kymvpy4cmrzz7k4i-media-player-info-24
```
