From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: 1.5.2 -> 1.5.3
Date: Mon, 19 Nov 2018 04:12:45 +0000
Message-ID: <50666.c439766478@nixpkgs.nixlore.dev>
In-Reply-To: <50666@nixpkgs.nixlore.dev>
References: <50666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50666#issuecomment-439766478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50666&attempt_id=f1bb0164-741a-426d-ba33-453bd3a8c82a)

Attempted: epoxy

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/mkylwjlpbmms2ylbznjgj29nbr4iivc6-epoxy-1.5.3-dev/lib/pkgconfig/epoxy.pc' includedir to output /nix/store/mkylwjlpbmms2ylbznjgj29nbr4iivc6-epoxy-1.5.3-dev
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ga2zvfqc7yq2b98dwy0c5s6hp8lq710p-epoxy-1.5.3/lib
patching script interpreter paths in /nix/store/ga2zvfqc7yq2b98dwy0c5s6hp8lq710p-epoxy-1.5.3
/nix/store/ga2zvfqc7yq2b98dwy0c5s6hp8lq710p-epoxy-1.5.3/lib/libepoxy.0.dylib: fixing dylib
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mkylwjlpbmms2ylbznjgj29nbr4iivc6-epoxy-1.5.3-dev/lib
patching script interpreter paths in /nix/store/mkylwjlpbmms2ylbznjgj29nbr4iivc6-epoxy-1.5.3-dev
/nix/store/ga2zvfqc7yq2b98dwy0c5s6hp8lq710p-epoxy-1.5.3
```
