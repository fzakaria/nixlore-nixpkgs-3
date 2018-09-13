From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamarin-prover: fix ghc 8.4 build
Date: Thu, 13 Sep 2018 10:02:46 +0000
Message-ID: <46597.c420953401@nixpkgs.nixlore.dev>
In-Reply-To: <46597@nixpkgs.nixlore.dev>
References: <46597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46597#issuecomment-420953401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46597&attempt_id=d7d36a52-8a91-4964-ab01-622e4e010fbe)

Attempted: tamarin-prover

Partial log (click to expand)
```
/nix/store/70r4arv1zmy3n5n6jw6aky4r0clgfx9k-tamarin-prover-1.4.0/bin is not in
the system search path.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/70r4arv1zmy3n5n6jw6aky4r0clgfx9k-tamarin-prover-1.4.0
shrinking /nix/store/70r4arv1zmy3n5n6jw6aky4r0clgfx9k-tamarin-prover-1.4.0/bin/.tamarin-prover-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/70r4arv1zmy3n5n6jw6aky4r0clgfx9k-tamarin-prover-1.4.0/bin
patching script interpreter paths in /nix/store/70r4arv1zmy3n5n6jw6aky4r0clgfx9k-tamarin-prover-1.4.0
checking for references to /build in /nix/store/70r4arv1zmy3n5n6jw6aky4r0clgfx9k-tamarin-prover-1.4.0...
/nix/store/70r4arv1zmy3n5n6jw6aky4r0clgfx9k-tamarin-prover-1.4.0
```
