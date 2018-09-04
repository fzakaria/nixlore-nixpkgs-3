From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arx-libertatis: 2017-10-30 -> 2018-08-26
Date: Tue, 04 Sep 2018 12:28:59 +0000
Message-ID: <46039.c418348669@nixpkgs.nixlore.dev>
In-Reply-To: <46039@nixpkgs.nixlore.dev>
References: <46039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46039#issuecomment-418348669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46039&attempt_id=68ff71c4-2f22-4374-ab27-7e043b286e1e)

Attempted: arx-libertatis

Partial log (click to expand)
```
[ 58%] Scaling arx-libertatis-1024.png to arx-libertatis-64.png
[ 58%] Scaling arx-libertatis-1024.png to arx-libertatis-48.png
[ 58%] Scaling arx-libertatis-1024.png to arx-libertatis-128.png
[ 58%] Scaling arx-libertatis-1024.png to arx-libertatis-192.png
[ 62%] Scaling arx-libertatis-1024.png to arx-libertatis-256.png
[ 66%] Scaling arx-libertatis-1024.png to arx-libertatis-512.png
[ 66%] Built target arx-libertatis-icon
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/md1mv9g0pxliz79f4wqbdjb5zpj6ms51-arx-libertatis-2018-08-26.drv' failed with exit code 2
error: build of '/nix/store/md1mv9g0pxliz79f4wqbdjb5zpj6ms51-arx-libertatis-2018-08-26.drv' failed
```
