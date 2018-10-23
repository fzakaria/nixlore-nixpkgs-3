From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.2.0 -> 3.2.1
Date: Tue, 23 Oct 2018 16:57:08 +0000
Message-ID: <48898.c432331242@nixpkgs.nixlore.dev>
In-Reply-To: <48898@nixpkgs.nixlore.dev>
References: <48898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48898#issuecomment-432331242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48898&attempt_id=cbfd2939-8dc1-4f2e-9da6-3d388541f725)

Attempted: sundials

Partial log (click to expand)
```
shrinking /nix/store/ar9s3y7pzmg2dk5ww7d4c4rq58bjwrmx-sundials-3.2.1/lib/libsundials_sunmatrixsparse.so.1.2.1
shrinking /nix/store/ar9s3y7pzmg2dk5ww7d4c4rq58bjwrmx-sundials-3.2.1/lib/libsundials_idas.so.2.2.1
shrinking /nix/store/ar9s3y7pzmg2dk5ww7d4c4rq58bjwrmx-sundials-3.2.1/lib/libsundials_sunlinsolsptfqmr.so.1.2.1
shrinking /nix/store/ar9s3y7pzmg2dk5ww7d4c4rq58bjwrmx-sundials-3.2.1/lib/libsundials_sunmatrixdense.so.1.2.1
shrinking /nix/store/ar9s3y7pzmg2dk5ww7d4c4rq58bjwrmx-sundials-3.2.1/lib/libsundials_sunlinsolband.so.1.2.1
shrinking /nix/store/ar9s3y7pzmg2dk5ww7d4c4rq58bjwrmx-sundials-3.2.1/lib/libsundials_sunlinsolspgmr.so.1.2.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ar9s3y7pzmg2dk5ww7d4c4rq58bjwrmx-sundials-3.2.1/lib
patching script interpreter paths in /nix/store/ar9s3y7pzmg2dk5ww7d4c4rq58bjwrmx-sundials-3.2.1
checking for references to /build in /nix/store/ar9s3y7pzmg2dk5ww7d4c4rq58bjwrmx-sundials-3.2.1...
```
