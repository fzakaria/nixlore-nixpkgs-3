From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.xdebug26: 2.6.0 -> 2.6.1
Date: Fri, 07 Sep 2018 16:10:20 +0000
Message-ID: <46205.c419488744@nixpkgs.nixlore.dev>
In-Reply-To: <46205@nixpkgs.nixlore.dev>
References: <46205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46205#issuecomment-419488744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46205&attempt_id=7fb98708-4e1c-4e1c-8ea3-d9e7b6ac2a57)

Attempted: php71Packages.xdebug26, php72Packages.xdebug26

Partial log (click to expand)
```
  |                                                                      |
  +----------------------------------------------------------------------+
shtool:echo:Warning: unable to determine terminal sequence for bold mode


post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8d4bjisar2zkpbf76mykwcqy1ggl9gr7-php-xdebug-2.6.1/lib
patching script interpreter paths in /nix/store/8d4bjisar2zkpbf76mykwcqy1ggl9gr7-php-xdebug-2.6.1
error: build of '/nix/store/m4nvhwi0l884jc335nkmy3c6b831iqaw-php-xdebug-2.6.1.drv' failed
```
