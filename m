From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.1.1 -> 3.1.2
Date: Wed, 08 Aug 2018 07:55:31 +0000
Message-ID: <44679.c411320264@nixpkgs.nixlore.dev>
In-Reply-To: <44679@nixpkgs.nixlore.dev>
References: <44679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44679#issuecomment-411320264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44679&attempt_id=7bb4723f-a56f-4183-942d-b906b894f26e)

Attempted: sundials

Partial log (click to expand)
```
shrinking /nix/store/qa1p6yvphg259s25wxf4ybvp2bsg1f4v-sundials-3.1.2/lib/libsundials_sunlinsoldense.so.1.1.2
shrinking /nix/store/qa1p6yvphg259s25wxf4ybvp2bsg1f4v-sundials-3.1.2/lib/libsundials_kinsol.so.3.1.2
shrinking /nix/store/qa1p6yvphg259s25wxf4ybvp2bsg1f4v-sundials-3.1.2/lib/libsundials_sunlinsolspbcgs.so.1.1.2
shrinking /nix/store/qa1p6yvphg259s25wxf4ybvp2bsg1f4v-sundials-3.1.2/lib/libsundials_sunmatrixband.so.1.1.2
shrinking /nix/store/qa1p6yvphg259s25wxf4ybvp2bsg1f4v-sundials-3.1.2/lib/libsundials_sunlinsolpcg.so.1.1.2
shrinking /nix/store/qa1p6yvphg259s25wxf4ybvp2bsg1f4v-sundials-3.1.2/lib/libsundials_ida.so.3.1.2
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qa1p6yvphg259s25wxf4ybvp2bsg1f4v-sundials-3.1.2/lib
patching script interpreter paths in /nix/store/qa1p6yvphg259s25wxf4ybvp2bsg1f4v-sundials-3.1.2
checking for references to /build in /nix/store/qa1p6yvphg259s25wxf4ybvp2bsg1f4v-sundials-3.1.2...
```
