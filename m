From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Wed, 17 Oct 2018 03:19:06 +0000
Message-ID: <48602.c430475598@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-430475598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=3447df9e-f962-4498-9649-437692394e73)

Attempted: boost, sqlite

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mkavxnzwi6likq4f3ihlcmv5nxnqkqni-boost-1.67_0/lib
patching script interpreter paths in /nix/store/mkavxnzwi6likq4f3ihlcmv5nxnqkqni-boost-1.67_0
checking for references to /build in /nix/store/mkavxnzwi6likq4f3ihlcmv5nxnqkqni-boost-1.67_0...
shrinking RPATHs of ELF executables and libraries in /nix/store/h40l1fvb06zi3cvy0blb375d0j7wg1hd-boost-1.67_0-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/h40l1fvb06zi3cvy0blb375d0j7wg1hd-boost-1.67_0-dev
checking for references to /build in /nix/store/h40l1fvb06zi3cvy0blb375d0j7wg1hd-boost-1.67_0-dev...
/nix/store/mkavxnzwi6likq4f3ihlcmv5nxnqkqni-boost-1.67_0
/nix/store/69cb698rvaf6w5d62hrw2l4mwc5yddhs-sqlite-3.24.0-bin
```
