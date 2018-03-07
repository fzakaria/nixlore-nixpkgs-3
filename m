From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_4_06.camlimages: 4.1.2 -> 5.0.0
Date: Wed, 07 Mar 2018 10:41:40 +0000
Message-ID: <36412.c371098099@nixpkgs.nixlore.dev>
In-Reply-To: <36412@nixpkgs.nixlore.dev>
References: <36412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36412#issuecomment-371098099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36412&attempt_id=c707dca0-85de-4b05-ae22-998c0621065c)

Partial log (click to expand)
```
shrinking /nix/store/9y1y68pl5bdg68b184c4kz1sa9sn9r7r-camlimages-5.0.0/lib/ocaml/4.06.1/site-lib/camlimages/gif/camlimages_gif.cmxs
shrinking /nix/store/9y1y68pl5bdg68b184c4kz1sa9sn9r7r-camlimages-5.0.0/lib/ocaml/4.06.1/site-lib/camlimages/freetype/camlimages_freetype.cmxs
shrinking /nix/store/9y1y68pl5bdg68b184c4kz1sa9sn9r7r-camlimages-5.0.0/lib/ocaml/4.06.1/site-lib/camlimages/exif/camlimages_exif.cmxs
shrinking /nix/store/9y1y68pl5bdg68b184c4kz1sa9sn9r7r-camlimages-5.0.0/lib/ocaml/4.06.1/site-lib/camlimages/core/camlimages.cmxs
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9y1y68pl5bdg68b184c4kz1sa9sn9r7r-camlimages-5.0.0/lib
patching script interpreter paths in /nix/store/9y1y68pl5bdg68b184c4kz1sa9sn9r7r-camlimages-5.0.0
checking for references to /build in /nix/store/9y1y68pl5bdg68b184c4kz1sa9sn9r7r-camlimages-5.0.0...
/nix/store/7vivic2lgh1cch56rgj6y5czi7cvrs35-camlimages-4.1.2
/nix/store/9y1y68pl5bdg68b184c4kz1sa9sn9r7r-camlimages-5.0.0
```
