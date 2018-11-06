From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: fix mysql issue, add mysql socket auth, and add a nixos test
Date: Tue, 06 Nov 2018 02:37:45 +0000
Message-ID: <49814.c436111384@nixpkgs.nixlore.dev>
In-Reply-To: <49814@nixpkgs.nixlore.dev>
References: <49814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49814#issuecomment-436111384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49814&attempt_id=8392f19e-e403-4ec7-9cfc-d9a167f6ffbd)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/routers/api/v1/repo
code.gitea.io/gitea/routers
code.gitea.io/gitea/routers/api/v1/user
code.gitea.io/gitea/routers/api/v1/admin
code.gitea.io/gitea/routers/api/v1/org
code.gitea.io/gitea/routers/admin
code.gitea.io/gitea/routers/api/v1
code.gitea.io/gitea/routers/routes
builder for '/nix/store/64ay7qkdrv53b2bsrz2n0bfq22x0a3zp-gitea-1.5.2.drv' failed with exit code 46
error: build of '/nix/store/64ay7qkdrv53b2bsrz2n0bfq22x0a3zp-gitea-1.5.2.drv' failed
```
