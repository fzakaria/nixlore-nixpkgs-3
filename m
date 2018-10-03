From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.1.2 -> 3.2.0
Date: Wed, 03 Oct 2018 08:48:03 +0000
Message-ID: <47719.c426558769@nixpkgs.nixlore.dev>
In-Reply-To: <47719@nixpkgs.nixlore.dev>
References: <47719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47719#issuecomment-426558769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47719&attempt_id=7a4ded83-2e8d-43d3-86d8-cb90ab648661)

Attempted: sundials

Partial log (click to expand)
```
shrinking /nix/store/whqd5h155h6z28xfpqnxjs25bwbv0n5v-sundials-3.2.0/lib/libsundials_sunlinsoldense.so.1.2.0
shrinking /nix/store/whqd5h155h6z28xfpqnxjs25bwbv0n5v-sundials-3.2.0/lib/libsundials_sunlinsolband.so.1.2.0
shrinking /nix/store/whqd5h155h6z28xfpqnxjs25bwbv0n5v-sundials-3.2.0/lib/libsundials_sunmatrixsparse.so.1.2.0
shrinking /nix/store/whqd5h155h6z28xfpqnxjs25bwbv0n5v-sundials-3.2.0/lib/libsundials_sunmatrixband.so.1.2.0
shrinking /nix/store/whqd5h155h6z28xfpqnxjs25bwbv0n5v-sundials-3.2.0/lib/libsundials_sunmatrixdense.so.1.2.0
shrinking /nix/store/whqd5h155h6z28xfpqnxjs25bwbv0n5v-sundials-3.2.0/lib/libsundials_nvecserial.so.3.2.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/whqd5h155h6z28xfpqnxjs25bwbv0n5v-sundials-3.2.0/lib
patching script interpreter paths in /nix/store/whqd5h155h6z28xfpqnxjs25bwbv0n5v-sundials-3.2.0
checking for references to /build in /nix/store/whqd5h155h6z28xfpqnxjs25bwbv0n5v-sundials-3.2.0...
```
