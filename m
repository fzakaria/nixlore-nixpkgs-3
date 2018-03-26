From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin-network: 3.4.0 -> 3.5.0
Date: Mon, 26 Mar 2018 00:14:52 +0000
Message-ID: <37817.c376015462@nixpkgs.nixlore.dev>
In-Reply-To: <37817@nixpkgs.nixlore.dev>
References: <37817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37817#issuecomment-376015462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37817&attempt_id=1a0846b7-ed5b-44d6-8e7d-ab645ac2f883)

Attempted: libbitcoin-network

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 libbitcoin-network.pc '/nix/store/gvr87w1shrva8rd3m1kd2lgzscjyfgfl-libbitcoin-network-3.5.0/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gvr87w1shrva8rd3m1kd2lgzscjyfgfl-libbitcoin-network-3.5.0
shrinking /nix/store/gvr87w1shrva8rd3m1kd2lgzscjyfgfl-libbitcoin-network-3.5.0/lib/libbitcoin-network.so.0.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gvr87w1shrva8rd3m1kd2lgzscjyfgfl-libbitcoin-network-3.5.0/lib
patching script interpreter paths in /nix/store/gvr87w1shrva8rd3m1kd2lgzscjyfgfl-libbitcoin-network-3.5.0
checking for references to /build in /nix/store/gvr87w1shrva8rd3m1kd2lgzscjyfgfl-libbitcoin-network-3.5.0...
/nix/store/gvr87w1shrva8rd3m1kd2lgzscjyfgfl-libbitcoin-network-3.5.0
```
