From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: init at 0.6rc1
Date: Thu, 21 Jun 2018 13:43:09 +0000
Message-ID: <42318.c399108019@nixpkgs.nixlore.dev>
In-Reply-To: <42318@nixpkgs.nixlore.dev>
References: <42318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42318#issuecomment-399108019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42318&attempt_id=2dc3281b-8de6-4b99-9143-2ceb21d1b5d5)

Attempted: clightning

Partial log (click to expand)
```
shrinking /nix/store/5mm0jlgflfk9zmn97my6h7xjp682jyx9-clightning-0.6rc1/libexec/c-lightning/lightning_closingd
shrinking /nix/store/5mm0jlgflfk9zmn97my6h7xjp682jyx9-clightning-0.6rc1/libexec/c-lightning/lightning_channeld
shrinking /nix/store/5mm0jlgflfk9zmn97my6h7xjp682jyx9-clightning-0.6rc1/bin/lightningd
shrinking /nix/store/5mm0jlgflfk9zmn97my6h7xjp682jyx9-clightning-0.6rc1/bin/lightning-cli
gzipping man pages under /nix/store/5mm0jlgflfk9zmn97my6h7xjp682jyx9-clightning-0.6rc1/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5mm0jlgflfk9zmn97my6h7xjp682jyx9-clightning-0.6rc1/libexec  /nix/store/5mm0jlgflfk9zmn97my6h7xjp682jyx9-clightning-0.6rc1/bin
patching script interpreter paths in /nix/store/5mm0jlgflfk9zmn97my6h7xjp682jyx9-clightning-0.6rc1
checking for references to /build in /nix/store/5mm0jlgflfk9zmn97my6h7xjp682jyx9-clightning-0.6rc1...
/nix/store/5mm0jlgflfk9zmn97my6h7xjp682jyx9-clightning-0.6rc1
```
