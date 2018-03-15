From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 5.10.3 -> 5.11.3
Date: Thu, 15 Mar 2018 11:56:55 +0000
Message-ID: <37093.c373351900@nixpkgs.nixlore.dev>
In-Reply-To: <37093@nixpkgs.nixlore.dev>
References: <37093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37093#issuecomment-373351900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37093&attempt_id=f5127ce4-f03b-47e4-b6d6-dfaaa7ecb0b9)

Attempted: rocksdb

Partial log (click to expand)
```
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7kjfr9d46z81riq3hxwgzdgi0zbl20i9-rocksdb-5.11.3-dev
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rxs4hf61jr7j6qj9v4i4h60nbxk5dm1f-rocksdb-5.11.3/lib
patching script interpreter paths in /nix/store/rxs4hf61jr7j6qj9v4i4h60nbxk5dm1f-rocksdb-5.11.3
/nix/store/rxs4hf61jr7j6qj9v4i4h60nbxk5dm1f-rocksdb-5.11.3/lib/librocksdb.5.11.3.dylib: fixing dylib
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/90qbn4cv0bfl2pj7q09f9bhjhj8w7vsd-rocksdb-5.11.3-static/lib
patching script interpreter paths in /nix/store/90qbn4cv0bfl2pj7q09f9bhjhj8w7vsd-rocksdb-5.11.3-static
/nix/store/7kjfr9d46z81riq3hxwgzdgi0zbl20i9-rocksdb-5.11.3-dev
```
