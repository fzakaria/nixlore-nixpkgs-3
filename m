From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.djangoql: 0.12.6 -> 0.13.0
Date: Mon, 30 Sep 2019 14:30:36 +0000
Message-ID: <69805.r295017615@nixpkgs.nixlore.dev>
In-Reply-To: <69805@nixpkgs.nixlore.dev>
References: <69805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69805#pullrequestreview-295017615
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression possibly in `paperless` package, it's broken on master and this may contribute to breaking it more.

```
[4 built (1 failed), 2 copied (46.1 MiB), 6.4 MiB DL]
error: build of '/nix/store/875d2bdsj2ycly8v1hsfgyl5dvz6g3g5-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69805
1 package failed to build:
paperless

2 package were build:
python27Packages.djangoql python37Packages.djangoql
```
