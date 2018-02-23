From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxipng: 1.0.0 -> 1.0.1
Date: Fri, 23 Feb 2018 12:56:42 +0000
Message-ID: <35385.c368002068@nixpkgs.nixlore.dev>
In-Reply-To: <35385@nixpkgs.nixlore.dev>
References: <35385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35385#issuecomment-368002068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35385&attempt_id=2ba65651-8d8d-4286-9018-9afa00be2a11)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5shhvqn0g5wzhmqpsr45lnnxvgdk1fdy-oxipng-1.0.1
shrinking /nix/store/5shhvqn0g5wzhmqpsr45lnnxvgdk1fdy-oxipng-1.0.1/bin/oxipng
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5shhvqn0g5wzhmqpsr45lnnxvgdk1fdy-oxipng-1.0.1/bin 
patching script interpreter paths in /nix/store/5shhvqn0g5wzhmqpsr45lnnxvgdk1fdy-oxipng-1.0.1
checking for references to /tmp/nix-build-oxipng-1.0.1.drv-0 in /nix/store/5shhvqn0g5wzhmqpsr45lnnxvgdk1fdy-oxipng-1.0.1...
/nix/store/5shhvqn0g5wzhmqpsr45lnnxvgdk1fdy-oxipng-1.0.1
```
