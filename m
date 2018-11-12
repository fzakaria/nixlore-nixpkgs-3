From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polar-bookshelf: 1.0.11 -> 1.0.13
Date: Mon, 12 Nov 2018 00:53:09 +0000
Message-ID: <50238.c437722288@nixpkgs.nixlore.dev>
In-Reply-To: <50238@nixpkgs.nixlore.dev>
References: <50238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50238#issuecomment-437722288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50238&attempt_id=1d578017-082e-447e-905b-44fdeb240706)

Attempted: polar-bookshelf

Partial log (click to expand)
```
  libnspr4.so -> found: /nix/store/3j1yjclv1j79zclna88cq0iyggwak82r-nspr-4.20/lib/libnspr4.so
  libffmpeg.so -> found: /nix/store/ay4hklfn2pzg67y7vijfwjx3ngxci24s-polar-bookshelf-1.0.13/lib/libffmpeg.so
  libasound.so.2 -> found: /nix/store/2fr0lj7chmfxw4xga178h0fknvfzmkw3-alsa-lib-1.1.6/lib/libasound.so.2
  libcups.so.2 -> found: /nix/store/l1vcyaqk31i479y2zcnjyvxh4kc3lq7p-cups-2.2.6-lib/lib/libcups.so.2
  libfontconfig.so.1 -> found: /nix/store/c394zcr40gx8x97iwyc4xng6glbk02by-fontconfig-2.12.6-lib/lib/libfontconfig.so.1
  libexpat.so.1 -> found: /nix/store/gfp4576pwlypwkwbbww5zlllfmf24ik2-expat-2.2.6/lib/libexpat.so.1
setting RPATH to: /nix/store/ay4hklfn2pzg67y7vijfwjx3ngxci24s-polar-bookshelf-1.0.13/lib:/nix/store/p4b0avnpcvvj6b108zba9j61fgir5b2k-gtk+3-3.22.30/lib:/nix/store/p4b0avnpcvvj6b108zba9j61fgir5b2k-gtk+3-3.22.30/lib:/nix/store/7k0zifnxasrzmkzdvvmbyqnni2dh8v74-pango-1.42.4/lib:/nix/store/7k0zifnxasrzmkzdvvmbyqnni2dh8v74-pango-1.42.4/lib:/nix/store/6hpvb6h5r728qc43nlqs8y934g7gxw55-atk-2.28.1/lib:/nix/store/17kwlq1vzy2fpaz6hhf8fr8njyimpqqk-cairo-1.15.14/lib:/nix/store/ar0k6fpylx2skacpj5ki45r6ni3q97vj-gdk-pixbuf-2.36.12/lib:/nix/store/njs4pvn9gs1zhikh0cdn7zw4aplpmbqm-glib-2.56.0/lib:/nix/store/njs4pvn9gs1zhikh0cdn7zw4aplpmbqm-glib-2.56.0/lib:/nix/store/jglz63ny49xcjjkd9240di4p0z05mspc-at-spi2-atk-2.26.2/lib:/nix/store/sa30r4wdh94qxy9bczw34pr59yxl84rk-dbus-1.12.10-lib/lib:/nix/store/gwayzrjd4klba13pn9jy0msgmsi9k5d0-libX11-1.6.6/lib:/nix/store/pplw91zq99lzj9x7qprngp6qcxlb0vcp-libxcb-1.13.1/lib:/nix/store/gbnbhlgwqyswwb463p0g6lah9kx0n0qd-libXi-1.7.9/lib:/nix/store/kcmvad4lh8iqh0gx6qy9dhs1c1b1jycq-libXcursor-1.1.15/lib:/nix/store/i2i7v250nrmdm1c2p2v7bw7p0nj5phvg-libXdamage-1.1.4/lib:/nix/store/k57h41rn09ji572pw9f9qan3ccc0faip-libXrandr-1.5.1/lib:/nix/store/lnfyv7ymygsb2w8wd837irlrsv7wbgm4-libXcomposite-0.4.4/lib:/nix/store/rib7ylnzqjnamm4n80v179x3hj4q01qr-libXext-1.3.3/lib:/nix/store/wrhg53l2dnzff4vi5yzfgbznky56vv67-libXfixes-5.0.3/lib:/nix/store/s3k9s8k2766d5dw50l5j5v6la46zmigi-libXrender-0.9.10/lib:/nix/store/gwayzrjd4klba13pn9jy0msgmsi9k5d0-libX11-1.6.6/lib:/nix/store/ikwg1kb6fxhi4vrznyrb2yics6ff9kvg-libXtst-1.2.3/lib:/nix/store/ca4p1ic6j63s20qjhqaq07k5w16017sx-libXScrnSaver-1.2.2/lib:/nix/store/njs4pvn9gs1zhikh0cdn7zw4aplpmbqm-glib-2.56.0/lib:/nix/store/6kmwmhx59d6ka5n0rzn36czgm4v6qfxm-nss-3.39/lib:/nix/store/6kmwmhx59d6ka5n0rzn36czgm4v6qfxm-nss-3.39/lib:/nix/store/6kmwmhx59d6ka5n0rzn36czgm4v6qfxm-nss-3.39/lib:/nix/store/3j1yjclv1j79zclna88cq0iyggwak82r-nspr-4.20/lib:/nix/store/ay4hklfn2pzg67y7vijfwjx3ngxci24s-polar-bookshelf-1.0.13/lib:/nix/store/2fr0lj7chmfxw4xga178h0fknvfzmkw3-alsa-lib-1.1.6/lib:/nix/store/l1vcyaqk31i479y2zcnjyvxh4kc3lq7p-cups-2.2.6-lib/lib:/nix/store/c394zcr40gx8x97iwyc4xng6glbk02by-fontconfig-2.12.6-lib/lib:/nix/store/gfp4576pwlypwkwbbww5zlllfmf24ik2-expat-2.2.6/lib
searching for dependencies of /nix/store/ay4hklfn2pzg67y7vijfwjx3ngxci24s-polar-bookshelf-1.0.13/lib/libffmpeg.so
searching for dependencies of /nix/store/ay4hklfn2pzg67y7vijfwjx3ngxci24s-polar-bookshelf-1.0.13/lib/libnode.so
/nix/store/ay4hklfn2pzg67y7vijfwjx3ngxci24s-polar-bookshelf-1.0.13
```
