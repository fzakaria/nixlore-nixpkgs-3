From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.3 -> 1.0.4
Date: Thu, 12 Apr 2018 16:26:48 +0000
Message-ID: <38861.c380865100@nixpkgs.nixlore.dev>
In-Reply-To: <38861@nixpkgs.nixlore.dev>
References: <38861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38861#issuecomment-380865100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38861&attempt_id=b2917709-754b-48b8-85d8-0dcf7e4ce345)

Attempted: brotli

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/45h508h87i40xa7ab6dpzi7vgck45j1m-brotli-1.0.4/bin
patching script interpreter paths in /nix/store/45h508h87i40xa7ab6dpzi7vgck45j1m-brotli-1.0.4
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0fgf15vw7klb47d3363xj5kcl07y4gw-brotli-1.0.4-dev/lib
patching script interpreter paths in /nix/store/a0fgf15vw7klb47d3363xj5kcl07y4gw-brotli-1.0.4-dev
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1p5ysr834r0kmjgg3hj4qn42ylv3hv2b-brotli-1.0.4-lib/lib
patching script interpreter paths in /nix/store/1p5ysr834r0kmjgg3hj4qn42ylv3hv2b-brotli-1.0.4-lib
/nix/store/45h508h87i40xa7ab6dpzi7vgck45j1m-brotli-1.0.4
```
