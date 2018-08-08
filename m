From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: enable working, fix fixable, disable broken tests
Date: Wed, 08 Aug 2018 20:46:46 +0000
Message-ID: <44739.c411546598@nixpkgs.nixlore.dev>
In-Reply-To: <44739@nixpkgs.nixlore.dev>
References: <44739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44739#issuecomment-411546598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44739&attempt_id=3cd86130-16b4-4efe-9d24-1e543ac97f4d)

Attempted: flex, jdupes, libbytesize, libndctl, pango, pmount, qt5.qtwebkit, texinfo, volume_key

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mha0f4x87dw9h872a2xsgm6c0sca7j9y-qtwebkit-5.212-alpha-01-26-2018-dev
strip is /nix/store/mfb9sfjif6nzka0p3mzs442xcx4338jx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mha0f4x87dw9h872a2xsgm6c0sca7j9y-qtwebkit-5.212-alpha-01-26-2018-dev/lib
patching script interpreter paths in /nix/store/mha0f4x87dw9h872a2xsgm6c0sca7j9y-qtwebkit-5.212-alpha-01-26-2018-dev
checking for references to /build in /nix/store/mha0f4x87dw9h872a2xsgm6c0sca7j9y-qtwebkit-5.212-alpha-01-26-2018-dev...
postPatchMkspecs
Moving /nix/store/gsz2bbsvwdzmgwmjacdm8wicbfp19n80-qtwebkit-5.212-alpha-01-26-2018/mkspecs to /nix/store/mha0f4x87dw9h872a2xsgm6c0sca7j9y-qtwebkit-5.212-alpha-01-26-2018-dev/mkspecs
rmdir: failed to remove '/nix/store/gsz2bbsvwdzmgwmjacdm8wicbfp19n80-qtwebkit-5.212-alpha-01-26-2018': Directory not empty
postPatchMkspecs
error: build of '/nix/store/2mkyah5d0jjggpkgw5in7gws5is1k1ka-libndctl-61.2.drv', '/nix/store/p2c8h3hzxklzci2a9wz61l7agbk98rjr-pmount-0.9.23.drv', '/nix/store/vmvd10s1fz2hi99rsaxy8z6dk8pg4jdl-volume_key-0.3.11.drv' failed
```
