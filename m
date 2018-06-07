From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.4.1 -> 1.4.2
Date: Thu, 07 Jun 2018 12:08:23 +0000
Message-ID: <41629.c395397315@nixpkgs.nixlore.dev>
In-Reply-To: <41629@nixpkgs.nixlore.dev>
References: <41629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41629#issuecomment-395397315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41629&attempt_id=d0a0ad53-ef07-452e-8d2d-8431d98c6b14)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/vendor/github.com/markbates/goth/providers/github
code.gitea.io/gitea/vendor/github.com/pquerna/otp/totp
code.gitea.io/gitea/vendor/github.com/jaytaylor/html2text
code.gitea.io/gitea/vendor/github.com/microcosm-cc/bluemonday
code.gitea.io/gitea/vendor/github.com/yohcop/openid-go
code.gitea.io/gitea/vendor/github.com/go-xorm/xorm
code.gitea.io/gitea/vendor/gopkg.in/testfixtures.v2
code.gitea.io/gitea/modules/auth/openid
builder for '/nix/store/n33qhx36k68cqbbb8wwaiwsw49vsr23b-gitea-1.4.2.drv' failed with exit code 35
error: build of '/nix/store/n33qhx36k68cqbbb8wwaiwsw49vsr23b-gitea-1.4.2.drv' failed
```
