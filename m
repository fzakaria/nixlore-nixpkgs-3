From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: include "options" directory in "data" output
Date: Mon, 29 Oct 2018 18:24:54 +0000
Message-ID: <49408.c434025518@nixpkgs.nixlore.dev>
In-Reply-To: <49408@nixpkgs.nixlore.dev>
References: <49408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49408#issuecomment-434025518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49408&attempt_id=a09f5b59-d876-4eaf-b7ed-3a1585d64bc2)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/models
code.gitea.io/gitea/modules/notification
code.gitea.io/gitea/modules/templates
code.gitea.io/gitea/modules/auth
code.gitea.io/gitea/modules/context
code.gitea.io/gitea/modules/lfs
code.gitea.io/gitea/routers/repo
code.gitea.io/gitea/routers/user
builder for '/nix/store/x63gclfvhydpn6dhmbrzzcyf2in5l00y-gitea-1.5.2.drv' failed with exit code 40
error: build of '/nix/store/x63gclfvhydpn6dhmbrzzcyf2in5l00y-gitea-1.5.2.drv' failed
```
