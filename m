From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxipng: init at 1.0.0
Date: Mon, 12 Feb 2018 00:15:34 +0000
Message-ID: <34829.c364804282@nixpkgs.nixlore.dev>
In-Reply-To: <34829@nixpkgs.nixlore.dev>
References: <34829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34829#issuecomment-364804282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34829&attempt_id=57bce348-e7ab-463f-a020-67890520110c)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7j0wv3a7ipn9iq20ykmcb33k82d21s0f-oxipng-1.0.0/bin
patching script interpreter paths in /nix/store/7j0wv3a7ipn9iq20ykmcb33k82d21s0f-oxipng-1.0.0
/nix/store/7j0wv3a7ipn9iq20ykmcb33k82d21s0f-oxipng-1.0.0
```
