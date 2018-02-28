From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.15.1 -> 0.16.0
Date: Wed, 28 Feb 2018 15:46:11 +0000
Message-ID: <36121.c369281442@nixpkgs.nixlore.dev>
In-Reply-To: <36121@nixpkgs.nixlore.dev>
References: <36121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36121#issuecomment-369281442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36121&attempt_id=d210ea82-8671-4a39-9474-12029d4d3972)

Partial log (click to expand)
```
shrinking /nix/store/bfqwgvk44b89cf2x7nfswgp9q4pn50xj-bitcoind-0.16.0/bin/bitcoind
shrinking /nix/store/bfqwgvk44b89cf2x7nfswgp9q4pn50xj-bitcoind-0.16.0/bin/bench_bitcoin
shrinking /nix/store/bfqwgvk44b89cf2x7nfswgp9q4pn50xj-bitcoind-0.16.0/bin/test_bitcoin
shrinking /nix/store/bfqwgvk44b89cf2x7nfswgp9q4pn50xj-bitcoind-0.16.0/lib/libbitcoinconsensus.so.0.0.0
gzipping man pages under /nix/store/bfqwgvk44b89cf2x7nfswgp9q4pn50xj-bitcoind-0.16.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bfqwgvk44b89cf2x7nfswgp9q4pn50xj-bitcoind-0.16.0/lib  /nix/store/bfqwgvk44b89cf2x7nfswgp9q4pn50xj-bitcoind-0.16.0/bin 
patching script interpreter paths in /nix/store/bfqwgvk44b89cf2x7nfswgp9q4pn50xj-bitcoind-0.16.0
checking for references to /tmp/nix-build-bitcoind-0.16.0.drv-0 in /nix/store/bfqwgvk44b89cf2x7nfswgp9q4pn50xj-bitcoind-0.16.0...
/nix/store/bfqwgvk44b89cf2x7nfswgp9q4pn50xj-bitcoind-0.16.0
```
