From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altcoins.bitcoin-abc: 3.6.7 -> 3.6.10
Date: Tue, 16 Oct 2018 13:14:21 +0000
Message-ID: <48561.c430232390@nixpkgs.nixlore.dev>
In-Reply-To: <48561@nixpkgs.nixlore.dev>
References: <48561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48561#issuecomment-430232390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48561&attempt_id=35307fe4-2ca3-40dd-9a26-4ec483d77707)

Attempted: altcoins.bitcoin-abc

Partial log (click to expand)
```
shrinking /nix/store/4s35x28ax2xjxqhbyz02yg8yc3bh7x06-bitcoin-abc-0.18.2/bin/bitcoin-seeder
shrinking /nix/store/4s35x28ax2xjxqhbyz02yg8yc3bh7x06-bitcoin-abc-0.18.2/bin/bitcoind
shrinking /nix/store/4s35x28ax2xjxqhbyz02yg8yc3bh7x06-bitcoin-abc-0.18.2/lib/libbitcoinconsensus.so.0.0.0
gzipping man pages under /nix/store/4s35x28ax2xjxqhbyz02yg8yc3bh7x06-bitcoin-abc-0.18.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4s35x28ax2xjxqhbyz02yg8yc3bh7x06-bitcoin-abc-0.18.2/lib  /nix/store/4s35x28ax2xjxqhbyz02yg8yc3bh7x06-bitcoin-abc-0.18.2/bin
patching script interpreter paths in /nix/store/4s35x28ax2xjxqhbyz02yg8yc3bh7x06-bitcoin-abc-0.18.2
checking for references to /build in /nix/store/4s35x28ax2xjxqhbyz02yg8yc3bh7x06-bitcoin-abc-0.18.2...
postPatchMkspecs
/nix/store/4s35x28ax2xjxqhbyz02yg8yc3bh7x06-bitcoin-abc-0.18.2
```
