From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: 3.14 -> 3.17
Date: Sun, 24 Jun 2018 18:44:16 +0000
Message-ID: <42466.c399778201@nixpkgs.nixlore.dev>
In-Reply-To: <42466@nixpkgs.nixlore.dev>
References: <42466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42466#issuecomment-399778201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42466&attempt_id=4b93ccab-6e53-4604-80ed-5bc4da0e4e28)

Attempted: nbd

Partial log (click to expand)
```
shrinking /nix/store/f6kxjqx3gimrgags2wwzv2c3vxzcwi9a-nbd-3.17/sbin/nbd-client
shrinking /nix/store/f6kxjqx3gimrgags2wwzv2c3vxzcwi9a-nbd-3.17/bin/nbd-trdump
shrinking /nix/store/f6kxjqx3gimrgags2wwzv2c3vxzcwi9a-nbd-3.17/bin/nbd-server
gzipping man pages under /nix/store/f6kxjqx3gimrgags2wwzv2c3vxzcwi9a-nbd-3.17/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6kxjqx3gimrgags2wwzv2c3vxzcwi9a-nbd-3.17/bin  /nix/store/f6kxjqx3gimrgags2wwzv2c3vxzcwi9a-nbd-3.17/sbin
patching script interpreter paths in /nix/store/f6kxjqx3gimrgags2wwzv2c3vxzcwi9a-nbd-3.17
checking for references to /build in /nix/store/f6kxjqx3gimrgags2wwzv2c3vxzcwi9a-nbd-3.17...
moving /nix/store/f6kxjqx3gimrgags2wwzv2c3vxzcwi9a-nbd-3.17/sbin/* to /nix/store/f6kxjqx3gimrgags2wwzv2c3vxzcwi9a-nbd-3.17/bin
/nix/store/f6kxjqx3gimrgags2wwzv2c3vxzcwi9a-nbd-3.17
```
