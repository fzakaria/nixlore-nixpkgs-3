From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgap: 4.8.3 -> 4.8.6
Date: Tue, 27 Feb 2018 05:33:45 +0000
Message-ID: <35767.c368752982@nixpkgs.nixlore.dev>
In-Reply-To: <35767@nixpkgs.nixlore.dev>
References: <35767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35767#issuecomment-368752982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35767&attempt_id=16e9fde8-7125-4eab-95b6-6c7a5e5bdecd)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libgap-4.8.6'
make[1]: Leaving directory '/build/libgap-4.8.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i71kgyvmgwabp4gm51yz0yazzkdhnq8k-libgap-4.8.6
shrinking /nix/store/i71kgyvmgwabp4gm51yz0yazzkdhnq8k-libgap-4.8.6/lib/libgap.so.4.8.6
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i71kgyvmgwabp4gm51yz0yazzkdhnq8k-libgap-4.8.6/lib
patching script interpreter paths in /nix/store/i71kgyvmgwabp4gm51yz0yazzkdhnq8k-libgap-4.8.6
checking for references to /build in /nix/store/i71kgyvmgwabp4gm51yz0yazzkdhnq8k-libgap-4.8.6...
/nix/store/i71kgyvmgwabp4gm51yz0yazzkdhnq8k-libgap-4.8.6
```
