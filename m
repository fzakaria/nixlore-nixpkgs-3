From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvloop: 0.13.0 -> 0.14.0
Date: Tue, 12 Nov 2019 00:24:10 +0000
Message-ID: <73247.c552678107@nixpkgs.nixlore.dev>
In-Reply-To: <73247@nixpkgs.nixlore.dev>
References: <73247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73247#issuecomment-552678107
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures are broken on master
```
[10 built (5 failed), 0.0 MiB DL]
error: build of '/nix/store/4jy9zgrp406bvr5d5rv4pq27hnf11drx-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73247
5 package failed to build:
python37Packages.fastapi python37Packages.sentry-sdk python38Packages.asyncpg python38Packages.datasette python38Packages.fastapi

16 package were build:
datasette mtprotoproxy python37Packages.asyncpg python37Packages.entrance python37Packages.entrance-with-router-features python37Packages.sanic python37Packages.starlette python37Packages.uvicorn python37Packages.uvloop python38Packages.entrance python38Packages.entrance-with-router-features python38Packages.sanic python38Packages.starlette python38Packages.uvicorn python38Packages.uvloop sourcehut.listssrht
```
