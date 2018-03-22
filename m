From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmediainfo: 17.12 -> 18.03
Date: Thu, 22 Mar 2018 23:23:06 +0000
Message-ID: <37664.c375489764@nixpkgs.nixlore.dev>
In-Reply-To: <37664@nixpkgs.nixlore.dev>
References: <37664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37664#issuecomment-375489764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37664&attempt_id=1fa90144-1495-405e-8caa-25f16564fd2a)

Attempted: libmediainfo

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libmediainfo-18.03.drv-0/MediaInfoLib/Project/GNU/Library/test'
make[1]: Leaving directory '/private/tmp/nix-build-libmediainfo-18.03.drv-0/MediaInfoLib/Project/GNU/Library/test'
removed '/nix/store/vfswkv7v6xyjmic53664dscr49nkhs4v-libmediainfo-18.03/lib/pkgconfig/libmediainfo.pc'
'libmediainfo.pc' -> '/nix/store/vfswkv7v6xyjmic53664dscr49nkhs4v-libmediainfo-18.03/lib/pkgconfig/libmediainfo.pc'
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vfswkv7v6xyjmic53664dscr49nkhs4v-libmediainfo-18.03/lib
patching script interpreter paths in /nix/store/vfswkv7v6xyjmic53664dscr49nkhs4v-libmediainfo-18.03
/nix/store/vfswkv7v6xyjmic53664dscr49nkhs4v-libmediainfo-18.03
```
