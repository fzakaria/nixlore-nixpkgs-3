From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport 18.03] gocryptfs: 1.1.1 -> 1.5
Date: Fri, 06 Jul 2018 18:37:10 +0000
Message-ID: <43124.c403114830@nixpkgs.nixlore.dev>
In-Reply-To: <43124@nixpkgs.nixlore.dev>
References: <43124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43124#issuecomment-403114830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43124&attempt_id=8af6e776-5b5f-4794-baa6-d169b6c7cdbd)

Attempted: gocryptfs

Partial log (click to expand)
```
strip is /nix/store/bvxfljaqw2qnkd7n1ab88bd67x4giwld-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hlx47zqpcd9j45xv5828d79qbb7qzmp8-streaming-commons-0.1.19/lib
patching script interpreter paths in /nix/store/hlx47zqpcd9j45xv5828d79qbb7qzmp8-streaming-commons-0.1.19
strip is /nix/store/bvxfljaqw2qnkd7n1ab88bd67x4giwld-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/1s79mbn0vdrckwh0wwyifvba5pxngc78-streaming-commons-0.1.19-doc
cannot build derivation '/nix/store/cn9sl9p63gmhnlpfy908v8al0x0dy065-http-client-0.5.10.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/723c9khxqkwkpxdj8vb6p1czk8biqjxn-http-client-tls-0.3.5.3.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/3h36cdjrpqrllxkcbq7rc986b0fcxck9-pandoc-2.0.6.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/84w7w7lzmzfrl45rw4jgin5hzs44lr1n-gocryptfs-v1.5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/84w7w7lzmzfrl45rw4jgin5hzs44lr1n-gocryptfs-v1.5.drv' failed
```
