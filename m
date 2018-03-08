From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlimages: fix regression
Date: Thu, 08 Mar 2018 07:38:22 +0000
Message-ID: <36476.c371405455@nixpkgs.nixlore.dev>
In-Reply-To: <36476@nixpkgs.nixlore.dev>
References: <36476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36476#issuecomment-371405455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36476&attempt_id=9ba653fc-5bce-4075-b76f-647b0f3ad5db)

Partial log (click to expand)
```
shrinking /nix/store/djxk67q9mhicmrzsnxic196rkbpf0vkk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_exif.so
shrinking /nix/store/djxk67q9mhicmrzsnxic196rkbpf0vkk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_gif.so
shrinking /nix/store/djxk67q9mhicmrzsnxic196rkbpf0vkk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_jpeg.so
shrinking /nix/store/djxk67q9mhicmrzsnxic196rkbpf0vkk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_all_formats.so
shrinking /nix/store/djxk67q9mhicmrzsnxic196rkbpf0vkk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_png.so
shrinking /nix/store/djxk67q9mhicmrzsnxic196rkbpf0vkk-camlimages-4.1.2/lib/ocaml/4.05.0/site-lib/camlimages/dllcamlimages_tiff.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/djxk67q9mhicmrzsnxic196rkbpf0vkk-camlimages-4.1.2/lib 
patching script interpreter paths in /nix/store/djxk67q9mhicmrzsnxic196rkbpf0vkk-camlimages-4.1.2
checking for references to /tmp/nix-build-camlimages-4.1.2.drv-0 in /nix/store/djxk67q9mhicmrzsnxic196rkbpf0vkk-camlimages-4.1.2...
```
