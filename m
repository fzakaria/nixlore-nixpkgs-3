From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcdio: 0.93 -> 2.0.0
Date: Sat, 24 Feb 2018 16:17:00 +0000
Message-ID: <35474.c368239255@nixpkgs.nixlore.dev>
In-Reply-To: <35474@nixpkgs.nixlore.dev>
References: <35474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35474#issuecomment-368239255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35474&attempt_id=42e22c8c-2c34-4239-a886-a87cb0386d04)

Partial log (click to expand)
```
shrinking /nix/store/zwxi5an93b13qpm3x661nayh8x959j6m-libcdio-2.0.0/lib/libiso9660++.so.0.0.0
shrinking /nix/store/zwxi5an93b13qpm3x661nayh8x959j6m-libcdio-2.0.0/lib/libudf.so.0.0.0
shrinking /nix/store/zwxi5an93b13qpm3x661nayh8x959j6m-libcdio-2.0.0/lib/libiso9660.so.11.0.0
shrinking /nix/store/zwxi5an93b13qpm3x661nayh8x959j6m-libcdio-2.0.0/lib/libcdio.so.18.0.0
gzipping man pages under /nix/store/zwxi5an93b13qpm3x661nayh8x959j6m-libcdio-2.0.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zwxi5an93b13qpm3x661nayh8x959j6m-libcdio-2.0.0/lib  /nix/store/zwxi5an93b13qpm3x661nayh8x959j6m-libcdio-2.0.0/bin
patching script interpreter paths in /nix/store/zwxi5an93b13qpm3x661nayh8x959j6m-libcdio-2.0.0
checking for references to /build in /nix/store/zwxi5an93b13qpm3x661nayh8x959j6m-libcdio-2.0.0...
/nix/store/zwxi5an93b13qpm3x661nayh8x959j6m-libcdio-2.0.0
```
