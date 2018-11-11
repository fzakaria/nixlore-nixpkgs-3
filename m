From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.5.2 -> 1.5.3
Date: Sun, 11 Nov 2018 13:10:02 +0000
Message-ID: <50229.c437668998@nixpkgs.nixlore.dev>
In-Reply-To: <50229@nixpkgs.nixlore.dev>
References: <50229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50229#issuecomment-437668998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50229&attempt_id=8effa79f-60d0-4069-93ef-e58d2d1b1f7e)

Attempted: gitea

Partial log (click to expand)
```
code.gitea.io/gitea/modules/cache
code.gitea.io/gitea/modules/options
code.gitea.io/gitea/modules/validation
code.gitea.io/gitea/modules/highlight
code.gitea.io/gitea/modules/base
code.gitea.io/gitea/modules/mailer
code.gitea.io/gitea/modules/markup
code.gitea.io/gitea/modules/markup/markdown
builder for '/nix/store/qj0dqp2i8z117awli5n42fymbylhj00v-gitea-1.5.3.drv' failed with exit code 43
error: build of '/nix/store/qj0dqp2i8z117awli5n42fymbylhj00v-gitea-1.5.3.drv' failed
```
