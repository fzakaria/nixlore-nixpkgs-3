From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: 3.14 -> 3.17
Date: Sun, 24 Jun 2018 18:45:40 +0000
Message-ID: <42466.c399778294@nixpkgs.nixlore.dev>
In-Reply-To: <42466@nixpkgs.nixlore.dev>
References: <42466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42466#issuecomment-399778294
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42466&attempt_id=af12a864-1698-4790-9c4f-c6685e4fd3fe)

Attempted: nbd

Partial log (click to expand)
```
shrinking /nix/store/68fashyh29in7dl6l6m5favz1pzl967n-nbd-3.17/bin/nbd-server
shrinking /nix/store/68fashyh29in7dl6l6m5favz1pzl967n-nbd-3.17/bin/nbd-trdump
shrinking /nix/store/68fashyh29in7dl6l6m5favz1pzl967n-nbd-3.17/sbin/nbd-client
/nix/store/68fashyh29in7dl6l6m5favz1pzl967n-nbd-3.17
gzipping man pages under /nix/store/68fashyh29in7dl6l6m5favz1pzl967n-nbd-3.17/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/68fashyh29in7dl6l6m5favz1pzl967n-nbd-3.17/bin  /nix/store/68fashyh29in7dl6l6m5favz1pzl967n-nbd-3.17/sbin
patching script interpreter paths in /nix/store/68fashyh29in7dl6l6m5favz1pzl967n-nbd-3.17
checking for references to /build in /nix/store/68fashyh29in7dl6l6m5favz1pzl967n-nbd-3.17...
moving /nix/store/68fashyh29in7dl6l6m5favz1pzl967n-nbd-3.17/sbin/* to /nix/store/68fashyh29in7dl6l6m5favz1pzl967n-nbd-3.17/bin
```
