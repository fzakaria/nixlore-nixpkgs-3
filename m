From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunny: 1.1 -> 1.2
Date: Sun, 09 Sep 2018 14:08:37 +0000
Message-ID: <46384.c419718452@nixpkgs.nixlore.dev>
In-Reply-To: <46384@nixpkgs.nixlore.dev>
References: <46384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46384#issuecomment-419718452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46384&attempt_id=b54ab4df-5e70-4053-b042-cc45d276be83)

Attempted: bunny

Partial log (click to expand)
```
cp -r src/backend \
        "//nix/store/www9bkq1jpnwn15p5xy8c9v11c0xdxba-bunny-1.2/share/bunny/"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/www9bkq1jpnwn15p5xy8c9v11c0xdxba-bunny-1.2
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/www9bkq1jpnwn15p5xy8c9v11c0xdxba-bunny-1.2/bin
patching script interpreter paths in /nix/store/www9bkq1jpnwn15p5xy8c9v11c0xdxba-bunny-1.2
/nix/store/www9bkq1jpnwn15p5xy8c9v11c0xdxba-bunny-1.2/bin/bunny: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/www9bkq1jpnwn15p5xy8c9v11c0xdxba-bunny-1.2...
/nix/store/www9bkq1jpnwn15p5xy8c9v11c0xdxba-bunny-1.2
```
