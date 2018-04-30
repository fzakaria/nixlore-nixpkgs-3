From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.63.0 -> 0.64.0
Date: Mon, 30 Apr 2018 20:19:32 +0000
Message-ID: <39742.c385516394@nixpkgs.nixlore.dev>
In-Reply-To: <39742@nixpkgs.nixlore.dev>
References: <39742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39742#issuecomment-385516394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39742&attempt_id=d12636be-67ea-4f5a-8104-f487f42af5ce)

Attempted: poppler_utils

Partial log (click to expand)
```
cannot build derivation '/nix/store/zfq8zn3p0zcrcgysnz8zah5ydvldbjx1-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/h3cxp7mbd5gi30gmjk1k0nvcbmxy8jjz-libuv-1.20.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/bx0243fgb9z478sxxnkvh9s8wnk6vifd-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/qkmi6caq3wpdlpl76ck7i9yx7r5whjfq-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/8vfjcvk6hv0c554kqs8bb2ajdimzi88n-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/h4435kclnzllbr27q8fx80kv01ln1gm0-openjpeg-2.3.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/s4qxlsgh9m17dy36vd52py2ngim3hg4x-poppler-data-0.4.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/d1ifq1sy2wsassn6hznj1jlj3cjpzzr2-cairo-1.15.10.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/2vl2lsxlrmday8dky1a8pan637b9h866-poppler-utils-0.64.0.drv': 16 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2vl2lsxlrmday8dky1a8pan637b9h866-poppler-utils-0.64.0.drv' failed
```
