From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.4.1 -> 1.4.2
Date: Mon, 18 Jun 2018 16:56:48 +0000
Message-ID: <42169.c398122942@nixpkgs.nixlore.dev>
In-Reply-To: <42169@nixpkgs.nixlore.dev>
References: <42169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42169#issuecomment-398122942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42169&attempt_id=d49f369e-c32f-4188-b205-c1b78249f40d)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/vendor/golang.org/x/net/html/charset
code.gitea.io/gitea/modules/setting
code.gitea.io/gitea/modules/auth/oauth2
code.gitea.io/gitea/modules/highlight
code.gitea.io/gitea/modules/cache
code.gitea.io/gitea/modules/options
code.gitea.io/gitea/modules/util
code.gitea.io/gitea/modules/base
builder for '/nix/store/4qdyyi61b1mygs9y8hmjj77dwrnvfyxl-gitea-1.4.2.drv' failed with exit code 36
error: build of '/nix/store/4qdyyi61b1mygs9y8hmjj77dwrnvfyxl-gitea-1.4.2.drv' failed
```
