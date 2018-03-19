From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mq-cli: init at 1.0.0
Date: Mon, 19 Mar 2018 18:29:52 +0000
Message-ID: <37376.c374317982@nixpkgs.nixlore.dev>
In-Reply-To: <37376@nixpkgs.nixlore.dev>
References: <37376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37376#issuecomment-374317982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37376&attempt_id=671e86f0-b67b-4a44-8538-c8029b26d686)

Attempted: mq-cli

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/md8qwwsbi4g13g4zxz3fj7yrj53cgzhg-mq-cli-1.0.0
shrinking /nix/store/md8qwwsbi4g13g4zxz3fj7yrj53cgzhg-mq-cli-1.0.0/bin/mq
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/md8qwwsbi4g13g4zxz3fj7yrj53cgzhg-mq-cli-1.0.0/bin
patching script interpreter paths in /nix/store/md8qwwsbi4g13g4zxz3fj7yrj53cgzhg-mq-cli-1.0.0
checking for references to /tmp/nix-build-mq-cli-1.0.0.drv-0 in /nix/store/md8qwwsbi4g13g4zxz3fj7yrj53cgzhg-mq-cli-1.0.0...
/nix/store/md8qwwsbi4g13g4zxz3fj7yrj53cgzhg-mq-cli-1.0.0
```
