From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: 0.13.68 -> 0.13.69
Date: Wed, 23 May 2018 23:56:57 +0000
Message-ID: <41004.c391540594@nixpkgs.nixlore.dev>
In-Reply-To: <41004@nixpkgs.nixlore.dev>
References: <41004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41004#issuecomment-391540594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41004&attempt_id=192b5f80-f4e0-4134-b7ef-d9f16355c876)

Attempted: zziplib

Partial log (click to expand)
```
shrinking /nix/store/a3b5apx4zgxa4bhbd3bjrx2a832mcxc2-zziplib-0.13.69/lib/libzzipwrap-0.so.13.0.69
shrinking /nix/store/a3b5apx4zgxa4bhbd3bjrx2a832mcxc2-zziplib-0.13.69/lib/libzzipfseeko-0.so.13.0.69
shrinking /nix/store/a3b5apx4zgxa4bhbd3bjrx2a832mcxc2-zziplib-0.13.69/lib/libzzipmmapped-0.so.13.0.69
shrinking /nix/store/a3b5apx4zgxa4bhbd3bjrx2a832mcxc2-zziplib-0.13.69/lib/libzzip-0.so.13.0.69
gzipping man pages under /nix/store/a3b5apx4zgxa4bhbd3bjrx2a832mcxc2-zziplib-0.13.69/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3b5apx4zgxa4bhbd3bjrx2a832mcxc2-zziplib-0.13.69/lib  /nix/store/a3b5apx4zgxa4bhbd3bjrx2a832mcxc2-zziplib-0.13.69/bin
patching script interpreter paths in /nix/store/a3b5apx4zgxa4bhbd3bjrx2a832mcxc2-zziplib-0.13.69
checking for references to /build in /nix/store/a3b5apx4zgxa4bhbd3bjrx2a832mcxc2-zziplib-0.13.69...
/nix/store/a3b5apx4zgxa4bhbd3bjrx2a832mcxc2-zziplib-0.13.69
```
