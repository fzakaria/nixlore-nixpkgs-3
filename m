From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.5.2 -> 1.5.3
Date: Sun, 11 Nov 2018 11:08:08 +0000
Message-ID: <50229.c437660897@nixpkgs.nixlore.dev>
In-Reply-To: <50229@nixpkgs.nixlore.dev>
References: <50229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50229#issuecomment-437660897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50229&attempt_id=16fbcdf2-08be-43c7-b7a8-ac45410f507d)

Attempted: gitea

Partial log (click to expand)
```
        /nix/store/2jz7z8f6xnx1cv8vr6fmf21y96fg86ri-go-1.11/share/go/src/runtime/asm_arm64.s:1114 +0x4
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/document
code.gitea.io/gitea/vendor/github.com/couchbase/vellum
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/index
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/search
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/registry
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/search/searcher
code.gitea.io/gitea/vendor/github.com/blevesearch/bleve/search/query
builder for '/nix/store/qj0dqp2i8z117awli5n42fymbylhj00v-gitea-1.5.3.drv' failed with exit code 41
error: build of '/nix/store/qj0dqp2i8z117awli5n42fymbylhj00v-gitea-1.5.3.drv' failed
```
