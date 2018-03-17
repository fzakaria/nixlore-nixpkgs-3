From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbitcoin-client: 3.4.0 -> 3.5.0
Date: Sat, 17 Mar 2018 03:17:12 +0000
Message-ID: <37207.c373890475@nixpkgs.nixlore.dev>
In-Reply-To: <37207@nixpkgs.nixlore.dev>
References: <37207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37207#issuecomment-373890475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37207&attempt_id=4069e975-ef07-4e21-bc27-93f7ad588ae8)

Attempted: libbitcoin-client

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 libbitcoin-client.pc '/nix/store/sic06ybp5s1km3xakhgy8dlginzvgrdc-libbitcoin-client-3.5.0/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sic06ybp5s1km3xakhgy8dlginzvgrdc-libbitcoin-client-3.5.0
shrinking /nix/store/sic06ybp5s1km3xakhgy8dlginzvgrdc-libbitcoin-client-3.5.0/lib/libbitcoin-client.so.0.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sic06ybp5s1km3xakhgy8dlginzvgrdc-libbitcoin-client-3.5.0/lib
patching script interpreter paths in /nix/store/sic06ybp5s1km3xakhgy8dlginzvgrdc-libbitcoin-client-3.5.0
checking for references to /build in /nix/store/sic06ybp5s1km3xakhgy8dlginzvgrdc-libbitcoin-client-3.5.0...
/nix/store/sic06ybp5s1km3xakhgy8dlginzvgrdc-libbitcoin-client-3.5.0
```
