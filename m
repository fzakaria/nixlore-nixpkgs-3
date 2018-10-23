From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.2.0 -> 3.2.1
Date: Tue, 23 Oct 2018 16:52:20 +0000
Message-ID: <48898.c432329501@nixpkgs.nixlore.dev>
In-Reply-To: <48898@nixpkgs.nixlore.dev>
References: <48898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48898#issuecomment-432329501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48898&attempt_id=42a0d79e-09fb-438d-be40-bddc21a398d1)

Attempted: sundials

Partial log (click to expand)
```
shrinking /nix/store/992mnx2mjrk5bp51c584m7dncwd6lcs1-sundials-3.2.1/lib/libsundials_sunlinsoldense.so.1.2.1
shrinking /nix/store/992mnx2mjrk5bp51c584m7dncwd6lcs1-sundials-3.2.1/lib/libsundials_sunlinsolband.so.1.2.1
shrinking /nix/store/992mnx2mjrk5bp51c584m7dncwd6lcs1-sundials-3.2.1/lib/libsundials_sunmatrixsparse.so.1.2.1
shrinking /nix/store/992mnx2mjrk5bp51c584m7dncwd6lcs1-sundials-3.2.1/lib/libsundials_sunmatrixband.so.1.2.1
shrinking /nix/store/992mnx2mjrk5bp51c584m7dncwd6lcs1-sundials-3.2.1/lib/libsundials_sunmatrixdense.so.1.2.1
shrinking /nix/store/992mnx2mjrk5bp51c584m7dncwd6lcs1-sundials-3.2.1/lib/libsundials_nvecserial.so.3.2.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/992mnx2mjrk5bp51c584m7dncwd6lcs1-sundials-3.2.1/lib
patching script interpreter paths in /nix/store/992mnx2mjrk5bp51c584m7dncwd6lcs1-sundials-3.2.1
checking for references to /build in /nix/store/992mnx2mjrk5bp51c584m7dncwd6lcs1-sundials-3.2.1...
```
