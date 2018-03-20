From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxshmfence: 1.2 -> 1.3
Date: Tue, 20 Mar 2018 21:09:04 +0000
Message-ID: <37489.c374757458@nixpkgs.nixlore.dev>
In-Reply-To: <37489@nixpkgs.nixlore.dev>
References: <37489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37489#issuecomment-374757458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37489&attempt_id=1bbba88e-f429-4c6d-a3ed-4287fd894212)

Attempted: xorg.libxshmfence

Partial log (click to expand)
```
propagating requisites
post-installation fixup
Patching '/nix/store/nkx6xv5k68ck464y1czwim6127cp7wn5-libxshmfence-1.3-dev/lib/pkgconfig/xshmfence.pc' includedir to output /nix/store/nkx6xv5k68ck464y1czwim6127cp7wn5-libxshmfence-1.3-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2z1fbmrpzncrqbzlvyfmyr4c6ywp71mg-libxshmfence-1.3/lib
patching script interpreter paths in /nix/store/2z1fbmrpzncrqbzlvyfmyr4c6ywp71mg-libxshmfence-1.3
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nkx6xv5k68ck464y1czwim6127cp7wn5-libxshmfence-1.3-dev/lib
patching script interpreter paths in /nix/store/nkx6xv5k68ck464y1czwim6127cp7wn5-libxshmfence-1.3-dev
/nix/store/2z1fbmrpzncrqbzlvyfmyr4c6ywp71mg-libxshmfence-1.3
```
