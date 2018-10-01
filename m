From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.16.3 -> 0.17.0
Date: Mon, 01 Oct 2018 19:18:14 +0000
Message-ID: <47613.c426029632@nixpkgs.nixlore.dev>
In-Reply-To: <47613@nixpkgs.nixlore.dev>
References: <47613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47613#issuecomment-426029632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47613&attempt_id=e5565ef9-f8ac-4558-868b-717b1c845b6a)

Attempted: bitcoin

Partial log (click to expand)
```
shrinking /nix/store/iv2x6z1na8pnxk49lh03xc25dryd0pzm-bitcoin-0.17.0/bin/bitcoin-cli
shrinking /nix/store/iv2x6z1na8pnxk49lh03xc25dryd0pzm-bitcoin-0.17.0/bin/bitcoin-qt
shrinking /nix/store/iv2x6z1na8pnxk49lh03xc25dryd0pzm-bitcoin-0.17.0/bin/bitcoin-tx
gzipping man pages under /nix/store/iv2x6z1na8pnxk49lh03xc25dryd0pzm-bitcoin-0.17.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iv2x6z1na8pnxk49lh03xc25dryd0pzm-bitcoin-0.17.0/lib  /nix/store/iv2x6z1na8pnxk49lh03xc25dryd0pzm-bitcoin-0.17.0/bin
patching script interpreter paths in /nix/store/iv2x6z1na8pnxk49lh03xc25dryd0pzm-bitcoin-0.17.0
checking for references to /build in /nix/store/iv2x6z1na8pnxk49lh03xc25dryd0pzm-bitcoin-0.17.0...
postPatchMkspecs
/nix/store/iv2x6z1na8pnxk49lh03xc25dryd0pzm-bitcoin-0.17.0
```
