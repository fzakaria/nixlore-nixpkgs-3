From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlimages: fix regression
Date: Thu, 08 Mar 2018 07:50:00 +0000
Message-ID: <36476.c371407706@nixpkgs.nixlore.dev>
In-Reply-To: <36476@nixpkgs.nixlore.dev>
References: <36476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36476#issuecomment-371407706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36476&attempt_id=545c800e-4ce7-45ee-aa47-c8a76f49da51)

Partial log (click to expand)
```
shrinking /nix/store/ysnpqfsn5w9pgiy9m6fadbchiwf5irgk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_exif.so
shrinking /nix/store/ysnpqfsn5w9pgiy9m6fadbchiwf5irgk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_tiff.so
shrinking /nix/store/ysnpqfsn5w9pgiy9m6fadbchiwf5irgk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_jpeg.so
shrinking /nix/store/ysnpqfsn5w9pgiy9m6fadbchiwf5irgk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_png.so
shrinking /nix/store/ysnpqfsn5w9pgiy9m6fadbchiwf5irgk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_xpm.so
shrinking /nix/store/ysnpqfsn5w9pgiy9m6fadbchiwf5irgk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_gif.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ysnpqfsn5w9pgiy9m6fadbchiwf5irgk-camlimages-4.1.2/lib
patching script interpreter paths in /nix/store/ysnpqfsn5w9pgiy9m6fadbchiwf5irgk-camlimages-4.1.2
checking for references to /build in /nix/store/ysnpqfsn5w9pgiy9m6fadbchiwf5irgk-camlimages-4.1.2...
```
