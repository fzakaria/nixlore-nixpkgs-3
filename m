From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.4.3 -> 1.5.0 [backport to stable]
Date: Sun, 12 Aug 2018 18:38:35 +0000
Message-ID: <44940.c412363032@nixpkgs.nixlore.dev>
In-Reply-To: <44940@nixpkgs.nixlore.dev>
References: <44940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44940#issuecomment-412363032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44940&attempt_id=91426c4e-7791-48bf-9f50-51ebaaed65d3)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/modules/options
code.gitea.io/gitea/modules/base
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/index/scorch/segment
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/index/scorch/segment/mem
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/index/scorch/segment/zap
code.gitea.io/gitea/vendor/github.com/lafriks/xormstore
code.gitea.io/gitea/modules/auth/oauth2
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/index/scorch
builder for '/nix/store/7abwvxylvrrzmm1s00g221cjczami3yw-gitea-1.5.0.drv' failed with exit code 42
error: build of '/nix/store/7abwvxylvrrzmm1s00g221cjczami3yw-gitea-1.5.0.drv' failed
```
