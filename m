From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.5.1 -> 1.5.2
Date: Thu, 11 Oct 2018 11:17:53 +0000
Message-ID: <48206.c428917404@nixpkgs.nixlore.dev>
In-Reply-To: <48206@nixpkgs.nixlore.dev>
References: <48206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48206#issuecomment-428917404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48206&attempt_id=ff110391-8cd9-4ce1-aba5-0b4be0a9546f)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/index/scorch/segment/mem
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/index/scorch/segment/zap
code.gitea.io/gitea/vendor/github.com/lafriks/xormstore
code.gitea.io/gitea/modules/auth/oauth2
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/index/scorch
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve
code.gitea.io/gitea/vendor/github.com/ethantkoenig/rupture
code.gitea.io/gitea/modules/indexer
builder for '/nix/store/rz4y8f8pppi5k194gj7k89cskiapy8hf-gitea-1.5.2.drv' failed with exit code 46
error: build of '/nix/store/rz4y8f8pppi5k194gj7k89cskiapy8hf-gitea-1.5.2.drv' failed
```
