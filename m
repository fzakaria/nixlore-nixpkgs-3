From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bunny: init at 1.1
Date: Tue, 28 Aug 2018 21:15:20 +0000
Message-ID: <45714.c416743093@nixpkgs.nixlore.dev>
In-Reply-To: <45714@nixpkgs.nixlore.dev>
References: <45714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45714#issuecomment-416743093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45714&attempt_id=4479899d-a84d-4973-a2b0-9087e49c2fa2)

Attempted: bunny

Partial log (click to expand)
```
cp -r src/backend \
        "//nix/store/n87d3ck1z8if6xjv25ndsfqvgzwb9pkz-bunny-1.1/share/bunny/"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n87d3ck1z8if6xjv25ndsfqvgzwb9pkz-bunny-1.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n87d3ck1z8if6xjv25ndsfqvgzwb9pkz-bunny-1.1/bin
patching script interpreter paths in /nix/store/n87d3ck1z8if6xjv25ndsfqvgzwb9pkz-bunny-1.1
/nix/store/n87d3ck1z8if6xjv25ndsfqvgzwb9pkz-bunny-1.1/bin/bunny: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/n87d3ck1z8if6xjv25ndsfqvgzwb9pkz-bunny-1.1...
/nix/store/n87d3ck1z8if6xjv25ndsfqvgzwb9pkz-bunny-1.1
```
