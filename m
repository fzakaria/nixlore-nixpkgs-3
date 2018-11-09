From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.websockets: 6.0 -> 7.0
Date: Fri, 09 Nov 2018 00:14:36 +0000
Message-ID: <49959.c437203804@nixpkgs.nixlore.dev>
In-Reply-To: <49959@nixpkgs.nixlore.dev>
References: <49959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49959#issuecomment-437203804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49959&attempt_id=3cbf5fe9-11a0-412e-b380-4dfc821c04df)

Attempted: python36Packages.websockets

Partial log (click to expand)
```
Successfully installed websockets-7.0
/build/websockets-7.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b1hifhnvldzqahvkqwjn3pc71f6xkxqg-python3.6-websockets-7.0
shrinking /nix/store/b1hifhnvldzqahvkqwjn3pc71f6xkxqg-python3.6-websockets-7.0/lib/python3.6/site-packages/websockets/speedups.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b1hifhnvldzqahvkqwjn3pc71f6xkxqg-python3.6-websockets-7.0/lib
patching script interpreter paths in /nix/store/b1hifhnvldzqahvkqwjn3pc71f6xkxqg-python3.6-websockets-7.0
checking for references to /build in /nix/store/b1hifhnvldzqahvkqwjn3pc71f6xkxqg-python3.6-websockets-7.0...
/nix/store/b1hifhnvldzqahvkqwjn3pc71f6xkxqg-python3.6-websockets-7.0
```
