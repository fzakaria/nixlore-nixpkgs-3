From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.4.2 -> 1.4.3
Date: Mon, 23 Jul 2018 07:48:14 +0000
Message-ID: <43997.c406970260@nixpkgs.nixlore.dev>
In-Reply-To: <43997@nixpkgs.nixlore.dev>
References: <43997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43997#issuecomment-406970260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43997&attempt_id=19c19367-42d7-4fa5-adb2-bb6ebbcbf641)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/routers/api/v1/user
code.gitea.io/gitea/routers
code.gitea.io/gitea/routers/org
code.gitea.io/gitea/routers/api/v1/admin
code.gitea.io/gitea/routers/api/v1/org
code.gitea.io/gitea/routers/admin
code.gitea.io/gitea/routers/api/v1
code.gitea.io/gitea/routers/routes
builder for '/nix/store/1gnykrk5axfrgr76ymszpin02px7c0v3-gitea-1.4.3.drv' failed with exit code 43
error: build of '/nix/store/1gnykrk5axfrgr76ymszpin02px7c0v3-gitea-1.4.3.drv' failed
```
