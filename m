From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin-protocol: 3.4.0 -> 3.5.0
Date: Sat, 17 Mar 2018 04:12:48 +0000
Message-ID: <37212.c373892863@nixpkgs.nixlore.dev>
In-Reply-To: <37212@nixpkgs.nixlore.dev>
References: <37212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37212#issuecomment-373892863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37212&attempt_id=73fae01f-9ab4-49e2-95ce-77d71aca3a82)

Attempted: libbitcoin-protocol

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 libbitcoin-protocol.pc '/nix/store/qdqjbx7gkmdwkwaj9hkn74hrvfxc5i53-libbitcoin-protocol-3.5.0/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qdqjbx7gkmdwkwaj9hkn74hrvfxc5i53-libbitcoin-protocol-3.5.0
shrinking /nix/store/qdqjbx7gkmdwkwaj9hkn74hrvfxc5i53-libbitcoin-protocol-3.5.0/lib/libbitcoin-protocol.so.0.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qdqjbx7gkmdwkwaj9hkn74hrvfxc5i53-libbitcoin-protocol-3.5.0/lib
patching script interpreter paths in /nix/store/qdqjbx7gkmdwkwaj9hkn74hrvfxc5i53-libbitcoin-protocol-3.5.0
checking for references to /build in /nix/store/qdqjbx7gkmdwkwaj9hkn74hrvfxc5i53-libbitcoin-protocol-3.5.0...
/nix/store/qdqjbx7gkmdwkwaj9hkn74hrvfxc5i53-libbitcoin-protocol-3.5.0
```
