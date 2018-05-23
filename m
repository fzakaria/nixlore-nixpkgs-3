From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: 1.11 -> 1.12
Date: Wed, 23 May 2018 10:21:24 +0000
Message-ID: <40955.c391297782@nixpkgs.nixlore.dev>
In-Reply-To: <40955@nixpkgs.nixlore.dev>
References: <40955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40955#issuecomment-391297782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40955&attempt_id=dac2fea7-479b-4339-8255-47fde08a40e6)

Attempted: redshift

Partial log (click to expand)
```
shrinking /nix/store/wlvlzq981a83hap04n74v2kcsh56gh96-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so
shrinking /nix/store/wlvlzq981a83hap04n74v2kcsh56gh96-glib-networking-2.56.0/libexec/glib-pacrunner
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wlvlzq981a83hap04n74v2kcsh56gh96-glib-networking-2.56.0/lib  /nix/store/wlvlzq981a83hap04n74v2kcsh56gh96-glib-networking-2.56.0/libexec
patching script interpreter paths in /nix/store/wlvlzq981a83hap04n74v2kcsh56gh96-glib-networking-2.56.0
checking for references to /build in /nix/store/wlvlzq981a83hap04n74v2kcsh56gh96-glib-networking-2.56.0...
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
cannot build derivation '/nix/store/bsh3smym4a5a9qp5p6wqb0205sq4lj17-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dadx3cp50y1nh7gz9930g1xn211ysfc2-redshift-1.12.drv': 2 dependencies couldn't be built
error: build of '/nix/store/dadx3cp50y1nh7gz9930g1xn211ysfc2-redshift-1.12.drv' failed
```
