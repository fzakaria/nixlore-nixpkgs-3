From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_4_06.camlimages: 4.1.2 -> 5.0.0
Date: Wed, 07 Mar 2018 10:28:55 +0000
Message-ID: <36412.c371094550@nixpkgs.nixlore.dev>
In-Reply-To: <36412@nixpkgs.nixlore.dev>
References: <36412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36412#issuecomment-371094550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36412&attempt_id=93c7d3b1-3171-4a3a-9cdf-957de201dd04)

Partial log (click to expand)
```
shrinking /nix/store/p2ckjvsndj6w0r42q23m5h57qabrwlsl-camlimages-5.0.0/lib/ocaml/4.06.1/site-lib/camlimages/tiff/camlimages_tiff.cmxs
/nix/store/p2ckjvsndj6w0r42q23m5h57qabrwlsl-camlimages-5.0.0
shrinking /nix/store/p2ckjvsndj6w0r42q23m5h57qabrwlsl-camlimages-5.0.0/lib/ocaml/4.06.1/site-lib/camlimages/jpeg/camlimages_jpeg.cmxs
shrinking /nix/store/p2ckjvsndj6w0r42q23m5h57qabrwlsl-camlimages-5.0.0/lib/ocaml/4.06.1/site-lib/camlimages/exif/camlimages_exif.cmxs
shrinking /nix/store/p2ckjvsndj6w0r42q23m5h57qabrwlsl-camlimages-5.0.0/lib/ocaml/4.06.1/site-lib/camlimages/gif/camlimages_gif.cmxs
shrinking /nix/store/p2ckjvsndj6w0r42q23m5h57qabrwlsl-camlimages-5.0.0/lib/ocaml/4.06.1/site-lib/camlimages/freetype/camlimages_freetype.cmxs
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p2ckjvsndj6w0r42q23m5h57qabrwlsl-camlimages-5.0.0/lib 
patching script interpreter paths in /nix/store/p2ckjvsndj6w0r42q23m5h57qabrwlsl-camlimages-5.0.0
checking for references to /tmp/nix-build-camlimages-5.0.0.drv-0 in /nix/store/p2ckjvsndj6w0r42q23m5h57qabrwlsl-camlimages-5.0.0...
```
