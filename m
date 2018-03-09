From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soxr: 0.1.2 -> 0.1.3
Date: Fri, 09 Mar 2018 21:48:27 +0000
Message-ID: <36695.c371954730@nixpkgs.nixlore.dev>
In-Reply-To: <36695@nixpkgs.nixlore.dev>
References: <36695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36695#issuecomment-371954730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36695&attempt_id=5d3e686e-9f1b-4b44-bab9-e9ebd6871b65)

Partial log (click to expand)
```
Moving /nix/store/2lnm13p4vxj1xx94fxd1rh5lcp2815f0-soxr-0.1.3/share/doc to /nix/store/7n4m38qxrpaabw05xhh9lrbk9pmkkdv5-soxr-0.1.3-doc/share/doc
Removing empty /nix/store/2lnm13p4vxj1xx94fxd1rh5lcp2815f0-soxr-0.1.3/share/ and (possibly) its parents
Patching '/nix/store/2lnm13p4vxj1xx94fxd1rh5lcp2815f0-soxr-0.1.3/lib/pkgconfig/soxr-lsr.pc' includedir to output /nix/store/2lnm13p4vxj1xx94fxd1rh5lcp2815f0-soxr-0.1.3
Patching '/nix/store/2lnm13p4vxj1xx94fxd1rh5lcp2815f0-soxr-0.1.3/lib/pkgconfig/soxr.pc' includedir to output /nix/store/2lnm13p4vxj1xx94fxd1rh5lcp2815f0-soxr-0.1.3
strip is /nix/store/sd1yb0p2yx3ak2qkz1a687zw5zlmbnzg-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2lnm13p4vxj1xx94fxd1rh5lcp2815f0-soxr-0.1.3/lib
patching script interpreter paths in /nix/store/2lnm13p4vxj1xx94fxd1rh5lcp2815f0-soxr-0.1.3
strip is /nix/store/sd1yb0p2yx3ak2qkz1a687zw5zlmbnzg-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7n4m38qxrpaabw05xhh9lrbk9pmkkdv5-soxr-0.1.3-doc
/nix/store/2lnm13p4vxj1xx94fxd1rh5lcp2815f0-soxr-0.1.3
```
