From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: 2.5.0 -> 2.6.0
Date: Wed, 23 May 2018 15:04:36 +0000
Message-ID: <40977.c391381458@nixpkgs.nixlore.dev>
In-Reply-To: <40977@nixpkgs.nixlore.dev>
References: <40977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40977#issuecomment-391381458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40977&attempt_id=40788407-c570-4c0f-898c-a7746f5e889e)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/ssgcilp8ifjbfy9rgpkb7rw5aqkwk6ly-radare2-2.6.0/lib/libr_crypto.so.2.6.0
shrinking /nix/store/ssgcilp8ifjbfy9rgpkb7rw5aqkwk6ly-radare2-2.6.0/lib/libr_hash.so.2.6.0
shrinking /nix/store/ssgcilp8ifjbfy9rgpkb7rw5aqkwk6ly-radare2-2.6.0/lib/libr_util.so.2.6.0
gzipping man pages under /nix/store/ssgcilp8ifjbfy9rgpkb7rw5aqkwk6ly-radare2-2.6.0/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ssgcilp8ifjbfy9rgpkb7rw5aqkwk6ly-radare2-2.6.0/lib  /nix/store/ssgcilp8ifjbfy9rgpkb7rw5aqkwk6ly-radare2-2.6.0/bin
patching script interpreter paths in /nix/store/ssgcilp8ifjbfy9rgpkb7rw5aqkwk6ly-radare2-2.6.0
/nix/store/ssgcilp8ifjbfy9rgpkb7rw5aqkwk6ly-radare2-2.6.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ssgcilp8ifjbfy9rgpkb7rw5aqkwk6ly-radare2-2.6.0...
/nix/store/ssgcilp8ifjbfy9rgpkb7rw5aqkwk6ly-radare2-2.6.0
```
