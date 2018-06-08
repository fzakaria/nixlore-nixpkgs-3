From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.6.21 -> 1.8.3
Date: Fri, 08 Jun 2018 12:43:53 +0000
Message-ID: <41684.c395749531@nixpkgs.nixlore.dev>
In-Reply-To: <41684@nixpkgs.nixlore.dev>
References: <41684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41684#issuecomment-395749531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41684&attempt_id=8ce6d16d-5fb8-4495-8c47-b6489bac15ec)

Attempted: libupnp

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l6gm5c626mv4bvi57d1i6bzb8dafid2h-libupnp-1.8.3
shrinking /nix/store/l6gm5c626mv4bvi57d1i6bzb8dafid2h-libupnp-1.8.3/lib/libupnp.so.10.2.0
shrinking /nix/store/l6gm5c626mv4bvi57d1i6bzb8dafid2h-libupnp-1.8.3/lib/libixml.so.10.0.1
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6gm5c626mv4bvi57d1i6bzb8dafid2h-libupnp-1.8.3/lib
patching script interpreter paths in /nix/store/l6gm5c626mv4bvi57d1i6bzb8dafid2h-libupnp-1.8.3
checking for references to /build in /nix/store/l6gm5c626mv4bvi57d1i6bzb8dafid2h-libupnp-1.8.3...
/nix/store/l6gm5c626mv4bvi57d1i6bzb8dafid2h-libupnp-1.8.3
```
