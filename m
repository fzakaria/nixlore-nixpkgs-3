From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cram: fix tests
Date: Mon, 19 Feb 2018 19:42:05 +0000
Message-ID: <35191.c366786565@nixpkgs.nixlore.dev>
In-Reply-To: <35191@nixpkgs.nixlore.dev>
References: <35191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35191#issuecomment-366786565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35191&attempt_id=c071c7fb-87a4-40df-82a5-b54c44ae0ae0)

Partial log (click to expand)
```
strip is /nix/store/qp4g6waq07493xinscfmba5qkl22fspd-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a04af4h2kjnj28c9lggsb4dgs77j361f-python3.6-cram-0.7/lib  /nix/store/a04af4h2kjnj28c9lggsb4dgs77j361f-python3.6-cram-0.7/bin
patching script interpreter paths in /nix/store/a04af4h2kjnj28c9lggsb4dgs77j361f-python3.6-cram-0.7
checking for references to /build in /nix/store/a04af4h2kjnj28c9lggsb4dgs77j361f-python3.6-cram-0.7...
wrapping `/nix/store/a04af4h2kjnj28c9lggsb4dgs77j361f-python3.6-cram-0.7/bin/cram'...
running install tests
..s...ss...
# Ran 11 tests, 3 skipped, 0 failed.
/nix/store/7662z3biykaxcp8h9543zaq7hh9hgnbf-python2.7-cram-0.7
/nix/store/a04af4h2kjnj28c9lggsb4dgs77j361f-python3.6-cram-0.7
```
