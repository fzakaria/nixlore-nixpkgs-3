From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.2.3 -> 1.3.2
Date: Sun, 17 Dec 2017 04:34:01 +0000
Message-ID: <32742.r83989720@nixpkgs.nixlore.dev>
In-Reply-To: <32742@nixpkgs.nixlore.dev>
References: <32742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32742#pullrequestreview-83989720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
code.gitea.io/gitea/vendor/github.com/PuerkitoBio/goquery
code.gitea.io/gitea/integrations
code.gitea.io/gitea/modules/test
can't load package: package code.gitea.io/gitea/scripts: build constraints exclude all Go files in /tmp/nix-build-gitea-1.3.2.drv-0/go/src/code.gitea.io/gitea/scripts
installing
/tmp/nix-build-gitea-1.3.2.drv-0/go /tmp/nix-build-gitea-1.3.2.drv-0
/nix/store/qrrs86f3w24c0y8paxzv5fxy5gyqn2r1-stdenv/setup: fork: Cannot allocate memory
/nix/store/qrrs86f3w24c0y8paxzv5fxy5gyqn2r1-stdenv/setup: line 146: wait_for: No record of process 31102
builder for ‘/nix/store/06jxl0nlh4sjiy4hhx033ma6v1smasf6-gitea-1.3.2.drv’ failed with exit code 127
error: build of ‘/nix/store/06jxl0nlh4sjiy4hhx033ma6v1smasf6-gitea-1.3.2.drv’ failed
```
