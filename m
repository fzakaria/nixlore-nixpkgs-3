From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [backport] gitea: 1.3.3 -> 1.4.3 (security + bug fixes)
Date: Mon, 23 Jul 2018 11:03:18 +0000
Message-ID: <44005.c407020309@nixpkgs.nixlore.dev>
In-Reply-To: <44005@nixpkgs.nixlore.dev>
References: <44005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44005#issuecomment-407020309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44005&attempt_id=ec4f02d4-da53-45de-980c-467cb0b8a875)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/vendor/github.com/go-macaron/csrf
code.gitea.io/gitea/modules/validation
code.gitea.io/gitea/modules/setting
code.gitea.io/gitea/modules/util
code.gitea.io/gitea/modules/cache
code.gitea.io/gitea/modules/highlight
code.gitea.io/gitea/modules/options
code.gitea.io/gitea/modules/base
builder for '/nix/store/791kzjv7m4gxq4gzwcxa4nyzljf0q4jp-gitea-1.4.3.drv' failed with exit code 30
error: build of '/nix/store/791kzjv7m4gxq4gzwcxa4nyzljf0q4jp-gitea-1.4.3.drv' failed
```
