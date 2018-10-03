From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.70 -> 1.2.71
Date: Wed, 03 Oct 2018 17:36:52 +0000
Message-ID: <47782.c426728124@nixpkgs.nixlore.dev>
In-Reply-To: <47782@nixpkgs.nixlore.dev>
References: <47782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47782#issuecomment-426728124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47782&attempt_id=06429c62-c6b0-4008-be98-3451ab0ffc36)

Attempted: kotlin

Partial log (click to expand)
```
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvpm2kri8mmg9g0lqnq89wyr9dsd6dk1-kotlin-1.2.71/lib  /nix/store/xvpm2kri8mmg9g0lqnq89wyr9dsd6dk1-kotlin-1.2.71/bin
patching script interpreter paths in /nix/store/xvpm2kri8mmg9g0lqnq89wyr9dsd6dk1-kotlin-1.2.71
/nix/store/xvpm2kri8mmg9g0lqnq89wyr9dsd6dk1-kotlin-1.2.71/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/xvpm2kri8mmg9g0lqnq89wyr9dsd6dk1-kotlin-1.2.71/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/xvpm2kri8mmg9g0lqnq89wyr9dsd6dk1-kotlin-1.2.71/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/xvpm2kri8mmg9g0lqnq89wyr9dsd6dk1-kotlin-1.2.71/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/xvpm2kri8mmg9g0lqnq89wyr9dsd6dk1-kotlin-1.2.71/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/xvpm2kri8mmg9g0lqnq89wyr9dsd6dk1-kotlin-1.2.71...
/nix/store/xvpm2kri8mmg9g0lqnq89wyr9dsd6dk1-kotlin-1.2.71
```
