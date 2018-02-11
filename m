From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-addrlookup: 7 -> 9
Date: Sun, 11 Feb 2018 20:04:52 +0000
Message-ID: <34833.c364783059@nixpkgs.nixlore.dev>
In-Reply-To: <34833@nixpkgs.nixlore.dev>
References: <34833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34833#issuecomment-364783059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34833&attempt_id=3aa9e7b6-d2c5-40d6-913a-5490f98350b7)

Partial log (click to expand)
```
clang -Wall -O2 -I/nix/store/bx10ijr9nz94vrxdkavkicqmrgf9h59n-glib-2.54.3-dev/include/glib-2.0 -I/nix/store/lxyhv5v0rgfpnn6a9jc54m7pp9mfyqns-glib-2.54.3/lib/glib-2.0/include -std=c99   -c -o notmuch-addrlookup.o notmuch-addrlookup.c
clang   notmuch-addrlookup.o  -lnotmuch -L/nix/store/lxyhv5v0rgfpnn6a9jc54m7pp9mfyqns-glib-2.54.3/lib -lglib-2.0 -o notmuch-addrlookup
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s90dkxgac64mjrdysr6ja7374f5yjhs7-notmuch-addrlookup-9/bin
patching script interpreter paths in /nix/store/s90dkxgac64mjrdysr6ja7374f5yjhs7-notmuch-addrlookup-9
/nix/store/s90dkxgac64mjrdysr6ja7374f5yjhs7-notmuch-addrlookup-9
```
