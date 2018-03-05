From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: Add dependency on doxygen and xmlto
Date: Mon, 05 Mar 2018 11:29:30 +0000
Message-ID: <36334.c370391186@nixpkgs.nixlore.dev>
In-Reply-To: <36334@nixpkgs.nixlore.dev>
References: <36334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36334#issuecomment-370391186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36334&attempt_id=aa527d1f-730d-4140-b529-d856727c8ca8)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xbh730sifzllgbwk7v49dvljv924d88b-libpqxx-6.1.0
shrinking /nix/store/xbh730sifzllgbwk7v49dvljv924d88b-libpqxx-6.1.0/lib/libpqxx-6.1.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xbh730sifzllgbwk7v49dvljv924d88b-libpqxx-6.1.0/lib  /nix/store/xbh730sifzllgbwk7v49dvljv924d88b-libpqxx-6.1.0/bin
patching script interpreter paths in /nix/store/xbh730sifzllgbwk7v49dvljv924d88b-libpqxx-6.1.0
/nix/store/xbh730sifzllgbwk7v49dvljv924d88b-libpqxx-6.1.0/bin/pqxx-config: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/xbh730sifzllgbwk7v49dvljv924d88b-libpqxx-6.1.0...
/nix/store/xbh730sifzllgbwk7v49dvljv924d88b-libpqxx-6.1.0
```
