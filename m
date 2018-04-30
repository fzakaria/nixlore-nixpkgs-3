From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.7.0 -> 1.7.1
Date: Mon, 30 Apr 2018 21:31:29 +0000
Message-ID: <39752.c385535104@nixpkgs.nixlore.dev>
In-Reply-To: <39752@nixpkgs.nixlore.dev>
References: <39752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39752#issuecomment-385535104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39752&attempt_id=4f56a8dc-e6bb-4b24-8afd-0cb26cbe44f4)

Attempted: opendht

Partial log (click to expand)
```
shrinking /nix/store/p8kamq003wwjxz34simml968nm3qrif3-opendht-1.7.1/bin/dhtscanner
shrinking /nix/store/p8kamq003wwjxz34simml968nm3qrif3-opendht-1.7.1/bin/dhtchat
shrinking /nix/store/p8kamq003wwjxz34simml968nm3qrif3-opendht-1.7.1/bin/dhtnode
shrinking /nix/store/p8kamq003wwjxz34simml968nm3qrif3-opendht-1.7.1/lib/libopendht.so.0.0.0
gzipping man pages under /nix/store/p8kamq003wwjxz34simml968nm3qrif3-opendht-1.7.1/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p8kamq003wwjxz34simml968nm3qrif3-opendht-1.7.1/lib  /nix/store/p8kamq003wwjxz34simml968nm3qrif3-opendht-1.7.1/bin
patching script interpreter paths in /nix/store/p8kamq003wwjxz34simml968nm3qrif3-opendht-1.7.1
checking for references to /build in /nix/store/p8kamq003wwjxz34simml968nm3qrif3-opendht-1.7.1...
/nix/store/p8kamq003wwjxz34simml968nm3qrif3-opendht-1.7.1
```
