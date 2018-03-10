From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valum: 0.3.14 -> 0.3.15
Date: Sat, 10 Mar 2018 00:00:17 +0000
Message-ID: <36710.c371979569@nixpkgs.nixlore.dev>
In-Reply-To: <36710@nixpkgs.nixlore.dev>
References: <36710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36710#issuecomment-371979569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36710&attempt_id=5601ad6d-b5b1-4aed-95a5-574b7d25dac7)

Partial log (click to expand)
```
shrinking /nix/store/1qksv7b0lvj2vwdxsgmm5zbcagq5id72-valum-0.3.15/lib/vsgi-0.3/servers/libvsgi-scgi.so
shrinking /nix/store/1qksv7b0lvj2vwdxsgmm5zbcagq5id72-valum-0.3.15/lib/vsgi-0.3/servers/libvsgi-fastcgi.so
shrinking /nix/store/1qksv7b0lvj2vwdxsgmm5zbcagq5id72-valum-0.3.15/lib/vsgi-0.3/servers/libvsgi-cgi.so
shrinking /nix/store/1qksv7b0lvj2vwdxsgmm5zbcagq5id72-valum-0.3.15/lib/vsgi-0.3/servers/libvsgi-http.so
shrinking /nix/store/1qksv7b0lvj2vwdxsgmm5zbcagq5id72-valum-0.3.15/lib/libvsgi-0.3.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1qksv7b0lvj2vwdxsgmm5zbcagq5id72-valum-0.3.15/lib
patching script interpreter paths in /nix/store/1qksv7b0lvj2vwdxsgmm5zbcagq5id72-valum-0.3.15
checking for references to /build in /nix/store/1qksv7b0lvj2vwdxsgmm5zbcagq5id72-valum-0.3.15...
/nix/store/1qksv7b0lvj2vwdxsgmm5zbcagq5id72-valum-0.3.15
```
