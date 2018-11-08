From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: fix mysql issue, add mysql socket auth, and add a nixos test
Date: Thu, 08 Nov 2018 02:33:41 +0000
Message-ID: <49814.c436851973@nixpkgs.nixlore.dev>
In-Reply-To: <49814@nixpkgs.nixlore.dev>
References: <49814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49814#issuecomment-436851973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49814&attempt_id=6c933288-a73c-445f-9a62-92f5b04e0978)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/vendor/github.com/go-macaron/cache/memcache
code.gitea.io/gitea/vendor/gopkg.in/testfixtures.v2
code.gitea.io/gitea/modules/cache
code.gitea.io/gitea/modules/highlight
code.gitea.io/gitea/modules/base
code.gitea.io/gitea/modules/options
code.gitea.io/gitea/modules/markup
code.gitea.io/gitea/modules/markup/markdown
builder for '/nix/store/64ay7qkdrv53b2bsrz2n0bfq22x0a3zp-gitea-1.5.2.drv' failed with exit code 47
error: build of '/nix/store/64ay7qkdrv53b2bsrz2n0bfq22x0a3zp-gitea-1.5.2.drv' failed
```
