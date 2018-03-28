From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvheadend: 4.2.5 -> 4.2.6
Date: Wed, 28 Mar 2018 06:31:32 +0000
Message-ID: <37965.c376776973@nixpkgs.nixlore.dev>
In-Reply-To: <37965@nixpkgs.nixlore.dev>
References: <37965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37965#issuecomment-376776973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37965&attempt_id=eed88a86-d479-41c6-a4e7-79b53e62f3fb)

Attempted: tvheadend

Partial log (click to expand)
```
Building src/webui/static/intl/tvh.zh-Hans.js.gz
WEBUI std finished
make[2]: Leaving directory '/private/tmp/nix-build-tvheadend-4.2.6.drv-0/source'
make -f Makefile.webui WEBUI=debug compile-debug
make[2]: Entering directory '/private/tmp/nix-build-tvheadend-4.2.6.drv-0/source'
WEBUI debug finished
make[2]: Leaving directory '/private/tmp/nix-build-tvheadend-4.2.6.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-tvheadend-4.2.6.drv-0/source'
builder for '/nix/store/syz6ndfpcbqfky0d0w8bfws2a7h7pxsb-tvheadend-4.2.6.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/syz6ndfpcbqfky0d0w8bfws2a7h7pxsb-tvheadend-4.2.6.drv' failed
```
