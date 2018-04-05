From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogun: disable parallel building
Date: Thu, 05 Apr 2018 21:53:42 +0000
Message-ID: <38488.c379088460@nixpkgs.nixlore.dev>
In-Reply-To: <38488@nixpkgs.nixlore.dev>
References: <38488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38488#issuecomment-379088460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38488&attempt_id=4b5c2c4b-3952-4822-9bd9-8594c4c02cb9)

Attempted: shogun

Partial log (click to expand)
```
shrinking /nix/store/wr1izv3qadkjqqvqrmcxvcmmkfj432l0-shogun-6.0.0/share/shogun/examples/libshogun/streaming_onlineliblinear_sparse
shrinking /nix/store/wr1izv3qadkjqqvqrmcxvcmmkfj432l0-shogun-6.0.0/share/shogun/examples/libshogun/streaming_stringfeatures
shrinking /nix/store/wr1izv3qadkjqqvqrmcxvcmmkfj432l0-shogun-6.0.0/share/shogun/examples/libshogun/streaming_vwfeatures
shrinking /nix/store/wr1izv3qadkjqqvqrmcxvcmmkfj432l0-shogun-6.0.0/share/shogun/examples/libshogun/transfer_multitaskleastsquaresregression
shrinking /nix/store/wr1izv3qadkjqqvqrmcxvcmmkfj432l0-shogun-6.0.0/share/shogun/examples/libshogun/transfer_multitasklogisticregression
shrinking /nix/store/wr1izv3qadkjqqvqrmcxvcmmkfj432l0-shogun-6.0.0/share/shogun/examples/libshogun/variational_approx_example
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wr1izv3qadkjqqvqrmcxvcmmkfj432l0-shogun-6.0.0/lib
patching script interpreter paths in /nix/store/wr1izv3qadkjqqvqrmcxvcmmkfj432l0-shogun-6.0.0
checking for references to /build in /nix/store/wr1izv3qadkjqqvqrmcxvcmmkfj432l0-shogun-6.0.0...
```
