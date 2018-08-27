From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mandoc: 1.13.4 -> 1.14.4
Date: Mon, 27 Aug 2018 07:07:33 +0000
Message-ID: <45642.c416135014@nixpkgs.nixlore.dev>
In-Reply-To: <45642@nixpkgs.nixlore.dev>
References: <45642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45642#issuecomment-416135014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45642&attempt_id=bf8801f1-3f1f-429c-aabd-acfe44c98915)

Attempted: mandoc

Partial log (click to expand)
```
unpacking source archive /nix/store/pdsjsjbars1cdszw7cvyx1ddy5prjav9-mandoc-1.14.4.tar.gz
source root is mandoc-1.14.4
setting SOURCE_DATE_EPOCH to timestamp 1533739911 of file mandoc-1.14.4/tree.c
patching sources
configuring
configure flags: --prefix=/nix/store/h7cz0ipm6g7crpkj90sqv09h8c3q642n-mandoc-1.14.4
file config.log: writing...
env: 'make': No such file or directory
builder for '/nix/store/l83fzahi0vapd7s9xr7p5ng68dky6sdj-mandoc-1.14.4.drv' failed with exit code 127
error: build of '/nix/store/l83fzahi0vapd7s9xr7p5ng68dky6sdj-mandoc-1.14.4.drv' failed
```
