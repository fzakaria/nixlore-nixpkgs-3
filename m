From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] mosquitto: 1.4.15 -> 1.5.3
Date: Fri, 26 Oct 2018 20:13:56 +0000
Message-ID: <49186.c433529984@nixpkgs.nixlore.dev>
In-Reply-To: <49186@nixpkgs.nixlore.dev>
References: <49186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49186#issuecomment-433529984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49186&attempt_id=41aefe78-b741-4de8-ad15-c8e59b186543)

Attempted: mosquitto

Partial log (click to expand)
```
-- Installing: /nix/store/81wiikh6qx03000mjg86sbqnidpkrcf5-mosquitto-1.5.3/share/man/man7/mosquitto-tls.7
-- Installing: /nix/store/81wiikh6qx03000mjg86sbqnidpkrcf5-mosquitto-1.5.3/share/man/man7/mqtt.7
-- Installing: /nix/store/81wiikh6qx03000mjg86sbqnidpkrcf5-mosquitto-1.5.3/share/man/man8/mosquitto.8
post-installation fixup
gzipping man pages under /nix/store/81wiikh6qx03000mjg86sbqnidpkrcf5-mosquitto-1.5.3/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/81wiikh6qx03000mjg86sbqnidpkrcf5-mosquitto-1.5.3/lib  /nix/store/81wiikh6qx03000mjg86sbqnidpkrcf5-mosquitto-1.5.3/bin  /nix/store/81wiikh6qx03000mjg86sbqnidpkrcf5-mosquitto-1.5.3/sbin
patching script interpreter paths in /nix/store/81wiikh6qx03000mjg86sbqnidpkrcf5-mosquitto-1.5.3
moving /nix/store/81wiikh6qx03000mjg86sbqnidpkrcf5-mosquitto-1.5.3/sbin/* to /nix/store/81wiikh6qx03000mjg86sbqnidpkrcf5-mosquitto-1.5.3/bin
/nix/store/81wiikh6qx03000mjg86sbqnidpkrcf5-mosquitto-1.5.3
```
