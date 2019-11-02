From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.clikit: 0.3.2 -> 0.4.0
Date: Sat, 02 Nov 2019 23:38:48 +0000
Message-ID: <72629.r310793366@nixpkgs.nixlore.dev>
In-Reply-To: <72629@nixpkgs.nixlore.dev>
References: <72629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72629#pullrequestreview-310793366
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

causes regressions, I'll address later:

```
[7 built (6 failed), 4 copied (0.3 MiB), 0.1 MiB DL]
error: build of '/nix/store/zh1x4yqiqm4gm13prishmp1nr3zqfkdx-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72629
6 package failed to build:
poetry python27Packages.cleo python27Packages.poetry python37Packages.cleo python38Packages.cleo python38Packages.poetry

3 package were build:
python27Packages.clikit python37Packages.clikit python38Packages.clikit
```
