From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bitcoin: 0.16.3 -> 0.17.0
Date: Thu, 04 Oct 2018 07:24:54 +0000
Message-ID: <47855.c426912747@nixpkgs.nixlore.dev>
In-Reply-To: <47855@nixpkgs.nixlore.dev>
References: <47855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47855#issuecomment-426912747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47855&attempt_id=54f485f3-e5a7-480b-8eb2-bb200936ef47)

Attempted: bitcoin

Partial log (click to expand)
```
shrinking /nix/store/7ywlh6wgj6asidmnsz15fghqcg8h2knx-bitcoin-0.17.0/bin/bitcoin-cli
shrinking /nix/store/7ywlh6wgj6asidmnsz15fghqcg8h2knx-bitcoin-0.17.0/bin/bitcoin-qt
shrinking /nix/store/7ywlh6wgj6asidmnsz15fghqcg8h2knx-bitcoin-0.17.0/bin/bitcoin-tx
gzipping man pages under /nix/store/7ywlh6wgj6asidmnsz15fghqcg8h2knx-bitcoin-0.17.0/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7ywlh6wgj6asidmnsz15fghqcg8h2knx-bitcoin-0.17.0/lib  /nix/store/7ywlh6wgj6asidmnsz15fghqcg8h2knx-bitcoin-0.17.0/bin
patching script interpreter paths in /nix/store/7ywlh6wgj6asidmnsz15fghqcg8h2knx-bitcoin-0.17.0
checking for references to /build in /nix/store/7ywlh6wgj6asidmnsz15fghqcg8h2knx-bitcoin-0.17.0...
postPatchMkspecs
/nix/store/7ywlh6wgj6asidmnsz15fghqcg8h2knx-bitcoin-0.17.0
```
