From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin: 3.4.0 -> 3.5.0
Date: Sat, 17 Mar 2018 03:04:11 +0000
Message-ID: <37206.c373889821@nixpkgs.nixlore.dev>
In-Reply-To: <37206@nixpkgs.nixlore.dev>
References: <37206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37206#issuecomment-373889821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37206&attempt_id=4e66e8a7-58b0-46c3-98b9-51fa553b3f36)

Attempted: libbitcoin

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 libbitcoin.pc '/nix/store/h2am9cz6jbdi6amci5hlh11pc2zgmqpq-libbitcoin-3.5.0/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h2am9cz6jbdi6amci5hlh11pc2zgmqpq-libbitcoin-3.5.0
shrinking /nix/store/h2am9cz6jbdi6amci5hlh11pc2zgmqpq-libbitcoin-3.5.0/lib/libbitcoin.so.0.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2am9cz6jbdi6amci5hlh11pc2zgmqpq-libbitcoin-3.5.0/lib
patching script interpreter paths in /nix/store/h2am9cz6jbdi6amci5hlh11pc2zgmqpq-libbitcoin-3.5.0
checking for references to /build in /nix/store/h2am9cz6jbdi6amci5hlh11pc2zgmqpq-libbitcoin-3.5.0...
/nix/store/h2am9cz6jbdi6amci5hlh11pc2zgmqpq-libbitcoin-3.5.0
```
