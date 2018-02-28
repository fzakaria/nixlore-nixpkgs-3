From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.3.4 -> 1.5.0
Date: Wed, 28 Feb 2018 02:36:35 +0000
Message-ID: <35935.c369101176@nixpkgs.nixlore.dev>
In-Reply-To: <35935@nixpkgs.nixlore.dev>
References: <35935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35935#issuecomment-369101176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35935&attempt_id=a1559ee2-b9a3-4cb1-acb7-df3a1039f3f7)

Partial log (click to expand)
```
shrinking /nix/store/204499k26yrbhl1mq7spslsc5fvmb81b-opendht-1.5.0/bin/dhtchat
shrinking /nix/store/204499k26yrbhl1mq7spslsc5fvmb81b-opendht-1.5.0/bin/dhtscanner
shrinking /nix/store/204499k26yrbhl1mq7spslsc5fvmb81b-opendht-1.5.0/bin/dhtnode
shrinking /nix/store/204499k26yrbhl1mq7spslsc5fvmb81b-opendht-1.5.0/lib/libopendht.so.0.0.0
gzipping man pages under /nix/store/204499k26yrbhl1mq7spslsc5fvmb81b-opendht-1.5.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/204499k26yrbhl1mq7spslsc5fvmb81b-opendht-1.5.0/lib  /nix/store/204499k26yrbhl1mq7spslsc5fvmb81b-opendht-1.5.0/bin 
patching script interpreter paths in /nix/store/204499k26yrbhl1mq7spslsc5fvmb81b-opendht-1.5.0
checking for references to /tmp/nix-build-opendht-1.5.0.drv-0 in /nix/store/204499k26yrbhl1mq7spslsc5fvmb81b-opendht-1.5.0...
/nix/store/204499k26yrbhl1mq7spslsc5fvmb81b-opendht-1.5.0
```
