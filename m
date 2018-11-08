From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: fix mysql issue, add mysql socket auth, and add a nixos test
Date: Thu, 08 Nov 2018 11:43:11 +0000
Message-ID: <49814.c436966973@nixpkgs.nixlore.dev>
In-Reply-To: <49814@nixpkgs.nixlore.dev>
References: <49814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49814#issuecomment-436966973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49814&attempt_id=5e18d168-5d05-4131-bb54-8fdd44252c13)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/vendor/github.com/stretchr/testify/assert
code.gitea.io/gitea/vendor/gopkg.in/macaron.v1
code.gitea.io/gitea/vendor/github.com/keybase/go-crypto/openpgp
code.gitea.io/gitea/vendor/github.com/RoaringBitmap/roaring
code.gitea.io/gitea/modules/setting
code.gitea.io/gitea/modules/base
code.gitea.io/gitea/modules/mailer
code.gitea.io/gitea/modules/auth/oauth2
builder for '/nix/store/64ay7qkdrv53b2bsrz2n0bfq22x0a3zp-gitea-1.5.2.drv' failed with exit code 49
error: build of '/nix/store/64ay7qkdrv53b2bsrz2n0bfq22x0a3zp-gitea-1.5.2.drv' failed
```
