From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimg: 2.7 -> 2.7.4
Date: Wed, 28 Feb 2018 10:28:39 +0000
Message-ID: <36105.c369196168@nixpkgs.nixlore.dev>
In-Reply-To: <36105@nixpkgs.nixlore.dev>
References: <36105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36105#issuecomment-369196168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36105&attempt_id=8f21db2f-61cd-411b-b0b8-d5eb51b2f746)

Partial log (click to expand)
```
libtool: install: /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c .libs/libmvtools.lai /nix/store/6m05rwyyibxgxzbbl2i2lbwygv7x78vn-vapoursynth-mvtools-19/lib/vapoursynth/libmvtools.la
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/private/tmp/nix-build-vapoursynth-mvtools-19.drv-0/source'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6m05rwyyibxgxzbbl2i2lbwygv7x78vn-vapoursynth-mvtools-19/lib
patching script interpreter paths in /nix/store/6m05rwyyibxgxzbbl2i2lbwygv7x78vn-vapoursynth-mvtools-19
/nix/store/6m05rwyyibxgxzbbl2i2lbwygv7x78vn-vapoursynth-mvtools-19
/nix/store/3lz6lpwhsz90jr54ndkqkk3qgg3hndpa-zimg-2.7.4
/nix/store/zflg7jwhmvl91fvh31195fms6zva78zc-vapoursynth-R40
```
