From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cram: fix tests
Date: Mon, 19 Feb 2018 19:02:56 +0000
Message-ID: <35191.c366779043@nixpkgs.nixlore.dev>
In-Reply-To: <35191@nixpkgs.nixlore.dev>
References: <35191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35191#issuecomment-366779043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35191&attempt_id=b7590572-c3d2-40a0-8c2f-959f482b4942)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7662z3biykaxcp8h9543zaq7hh9hgnbf-python2.7-cram-0.7
strip is /nix/store/qp4g6waq07493xinscfmba5qkl22fspd-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7662z3biykaxcp8h9543zaq7hh9hgnbf-python2.7-cram-0.7/lib  /nix/store/7662z3biykaxcp8h9543zaq7hh9hgnbf-python2.7-cram-0.7/bin
patching script interpreter paths in /nix/store/7662z3biykaxcp8h9543zaq7hh9hgnbf-python2.7-cram-0.7
checking for references to /build in /nix/store/7662z3biykaxcp8h9543zaq7hh9hgnbf-python2.7-cram-0.7...
wrapping `/nix/store/7662z3biykaxcp8h9543zaq7hh9hgnbf-python2.7-cram-0.7/bin/cram'...
running install tests
..s...ss...
# Ran 11 tests, 3 skipped, 0 failed.
/nix/store/7662z3biykaxcp8h9543zaq7hh9hgnbf-python2.7-cram-0.7
```
