From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fix incorrect sha256
Date: Sat, 24 Mar 2018 11:35:35 +0000
Message-ID: <37728.c375876634@nixpkgs.nixlore.dev>
In-Reply-To: <37728@nixpkgs.nixlore.dev>
References: <37728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37728#issuecomment-375876634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37728&attempt_id=bfceb36b-d42d-4e02-908a-b114bbedaee5)

Attempted: krita

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2v7q3impmqzsgc5c11qsbv19gd9dbhn3-kio-5.44.0/lib
patching script interpreter paths in /nix/store/2v7q3impmqzsgc5c11qsbv19gd9dbhn3-kio-5.44.0
checking for references to /build in /nix/store/2v7q3impmqzsgc5c11qsbv19gd9dbhn3-kio-5.44.0...
postPatchMkspecs
Moving /nix/store/2v7q3impmqzsgc5c11qsbv19gd9dbhn3-kio-5.44.0/mkspecs to /nix/store/fdnjys9skjwqrx3lbg9kpkqzqanjvdaf-kio-5.44.0-dev/mkspecs
rmdir: failed to remove '/nix/store/2v7q3impmqzsgc5c11qsbv19gd9dbhn3-kio-5.44.0': Directory not empty
postPatchMkspecs
cannot build derivation '/nix/store/0qff4ky8zdl52iw4prqd53n89acq696y-krita-4.0.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0qff4ky8zdl52iw4prqd53n89acq696y-krita-4.0.0.drv' failed
```
