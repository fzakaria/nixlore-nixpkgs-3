From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.18 -> 2.42.0
Date: Sat, 03 Feb 2018 19:02:21 +0000
Message-ID: <34083.c362845256@nixpkgs.nixlore.dev>
In-Reply-To: <34083@nixpkgs.nixlore.dev>
References: <34083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34083#issuecomment-362845256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34083&attempt_id=6af17acc-5c5e-425a-9531-026ab32214e7)

Partial log (click to expand)
```
/nix/store/ks2ikcszrsn2a9z2hsyyyffzm6av03xn-librsvg-2.42.2/lib/librsvg-2.2.dylib: fixing dylib
/nix/store/ks2ikcszrsn2a9z2hsyyyffzm6av03xn-librsvg-2.42.2/lib/librsvg-2.2.dylib: fixing dylib
gzipping man pages under /nix/store/ks2ikcszrsn2a9z2hsyyyffzm6av03xn-librsvg-2.42.2/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ks2ikcszrsn2a9z2hsyyyffzm6av03xn-librsvg-2.42.2/lib  /nix/store/ks2ikcszrsn2a9z2hsyyyffzm6av03xn-librsvg-2.42.2/bin
patching script interpreter paths in /nix/store/ks2ikcszrsn2a9z2hsyyyffzm6av03xn-librsvg-2.42.2
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5i6nzgs99xyyrdn29nh90hsqri6ljync-librsvg-2.42.2-dev/lib
patching script interpreter paths in /nix/store/5i6nzgs99xyyrdn29nh90hsqri6ljync-librsvg-2.42.2-dev
/nix/store/ks2ikcszrsn2a9z2hsyyyffzm6av03xn-librsvg-2.42.2
```
