From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.3.2 -> 1.3.3
Date: Mon, 12 Mar 2018 02:16:52 +0000
Message-ID: <36812.c372175347@nixpkgs.nixlore.dev>
In-Reply-To: <36812@nixpkgs.nixlore.dev>
References: <36812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36812#issuecomment-372175347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36812&attempt_id=5579cb51-d9cc-435b-8eae-b9b24d6d6998)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/search/highlight/highlighter/html
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/index/upsidedown
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/analysis/tokenizer/unicode
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/analysis/lang/en
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/analysis/analyzer/standard
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/mapping
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/search/query
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve
builder for '/nix/store/4jxzmnhr8vxh32fw3hszgqz451b6cffa-gitea-1.3.3.drv' failed with exit code 42
[31;1merror:[0m build of '/nix/store/4jxzmnhr8vxh32fw3hszgqz451b6cffa-gitea-1.3.3.drv' failed
```
