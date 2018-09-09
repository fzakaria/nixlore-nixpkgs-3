From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunny: 1.1 -> 1.2
Date: Sun, 09 Sep 2018 14:09:14 +0000
Message-ID: <46384.c419718485@nixpkgs.nixlore.dev>
In-Reply-To: <46384@nixpkgs.nixlore.dev>
References: <46384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46384#issuecomment-419718485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46384&attempt_id=68c8b3a6-648a-45b2-a17a-920b582a72ff)

Attempted: bunny

Partial log (click to expand)
```
        "//nix/store/kazn5np66kaz17ilxydr55bqrllci0dh-bunny-1.2/bin/bunny"
mkdir -p "//nix/store/kazn5np66kaz17ilxydr55bqrllci0dh-bunny-1.2/share/bunny"
cp -r src/backend \
        "//nix/store/kazn5np66kaz17ilxydr55bqrllci0dh-bunny-1.2/share/bunny/"
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kazn5np66kaz17ilxydr55bqrllci0dh-bunny-1.2/bin
patching script interpreter paths in /nix/store/kazn5np66kaz17ilxydr55bqrllci0dh-bunny-1.2
/nix/store/kazn5np66kaz17ilxydr55bqrllci0dh-bunny-1.2/bin/bunny: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/kazn5np66kaz17ilxydr55bqrllci0dh-bunny-1.2
```
