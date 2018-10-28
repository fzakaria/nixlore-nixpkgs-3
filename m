From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: minor refactor
Date: Sun, 28 Oct 2018 15:43:05 +0000
Message-ID: <49329.c433716634@nixpkgs.nixlore.dev>
In-Reply-To: <49329@nixpkgs.nixlore.dev>
References: <49329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49329#issuecomment-433716634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49329&attempt_id=b00e93c3-138a-4917-968f-b7122decc8e6)

Attempted: fmt

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/ayfp18i1fhbls9xqkxjg47hvmja3l4ns-fmt-5.2.1/lib/cmake to /nix/store/gyqv8jbd7s69wwqq9q5c83nhrc4dhl2c-fmt-5.2.1-dev/lib/cmake
rmdir: failed to remove '/nix/store/ayfp18i1fhbls9xqkxjg47hvmja3l4ns-fmt-5.2.1/lib': Directory not empty
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ayfp18i1fhbls9xqkxjg47hvmja3l4ns-fmt-5.2.1/lib
patching script interpreter paths in /nix/store/ayfp18i1fhbls9xqkxjg47hvmja3l4ns-fmt-5.2.1
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gyqv8jbd7s69wwqq9q5c83nhrc4dhl2c-fmt-5.2.1-dev/lib
patching script interpreter paths in /nix/store/gyqv8jbd7s69wwqq9q5c83nhrc4dhl2c-fmt-5.2.1-dev
/nix/store/ayfp18i1fhbls9xqkxjg47hvmja3l4ns-fmt-5.2.1
```
