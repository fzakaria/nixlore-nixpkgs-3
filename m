From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.4.6 -> 2.4.7
Date: Mon, 28 May 2018 16:12:09 +0000
Message-ID: <41175.c392563460@nixpkgs.nixlore.dev>
In-Reply-To: <41175@nixpkgs.nixlore.dev>
References: <41175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41175#issuecomment-392563460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41175&attempt_id=0b545527-77cf-4af8-ba2e-e3e8b942cedd)

Attempted: wireshark-cli

The following builds were skipped because they don't evaluate on aarch64-linux: wireshark-gtk

Partial log (click to expand)
```
shrinking /nix/store/aqgymwi9z2q72vmn1nzk7kjvxilb9bx5-wireshark-cli-2.4.7/bin/sharkd
shrinking /nix/store/aqgymwi9z2q72vmn1nzk7kjvxilb9bx5-wireshark-cli-2.4.7/bin/rawshark
shrinking /nix/store/aqgymwi9z2q72vmn1nzk7kjvxilb9bx5-wireshark-cli-2.4.7/bin/tfshark
shrinking /nix/store/aqgymwi9z2q72vmn1nzk7kjvxilb9bx5-wireshark-cli-2.4.7/bin/tshark
gzipping man pages under /nix/store/aqgymwi9z2q72vmn1nzk7kjvxilb9bx5-wireshark-cli-2.4.7/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aqgymwi9z2q72vmn1nzk7kjvxilb9bx5-wireshark-cli-2.4.7/lib  /nix/store/aqgymwi9z2q72vmn1nzk7kjvxilb9bx5-wireshark-cli-2.4.7/bin
patching script interpreter paths in /nix/store/aqgymwi9z2q72vmn1nzk7kjvxilb9bx5-wireshark-cli-2.4.7
checking for references to /build in /nix/store/aqgymwi9z2q72vmn1nzk7kjvxilb9bx5-wireshark-cli-2.4.7...
/nix/store/aqgymwi9z2q72vmn1nzk7kjvxilb9bx5-wireshark-cli-2.4.7
```
