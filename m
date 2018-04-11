From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.0.0 -> 4.0.1
Date: Wed, 11 Apr 2018 05:48:55 +0000
Message-ID: <38723.c380334981@nixpkgs.nixlore.dev>
In-Reply-To: <38723@nixpkgs.nixlore.dev>
References: <38723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38723#issuecomment-380334981
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38723&attempt_id=b93bd1eb-96db-4090-a6c8-9cd60c982da7)

Attempted: krita

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vflb4k0q50qgzwbrhwdy6vcgfid5qls8-kio-5.44.0/lib
patching script interpreter paths in /nix/store/vflb4k0q50qgzwbrhwdy6vcgfid5qls8-kio-5.44.0
checking for references to /build in /nix/store/vflb4k0q50qgzwbrhwdy6vcgfid5qls8-kio-5.44.0...
postPatchMkspecs
Moving /nix/store/vflb4k0q50qgzwbrhwdy6vcgfid5qls8-kio-5.44.0/mkspecs to /nix/store/g9mnw0pwlijw6njv4h2xqgmzj8nf7a1x-kio-5.44.0-dev/mkspecs
rmdir: failed to remove '/nix/store/vflb4k0q50qgzwbrhwdy6vcgfid5qls8-kio-5.44.0': Directory not empty
postPatchMkspecs
cannot build derivation '/nix/store/816lgilcgh0v9p05394ac5rhlfaq86ps-krita-4.0.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/816lgilcgh0v9p05394ac5rhlfaq86ps-krita-4.0.1.drv' failed
```
