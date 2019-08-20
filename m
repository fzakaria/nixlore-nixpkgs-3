From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.wsproto: 0.14.1 -> 0.15.0
Date: Tue, 20 Aug 2019 21:59:35 +0000
Message-ID: <67124.r277464483@nixpkgs.nixlore.dev>
In-Reply-To: <67124@nixpkgs.nixlore.dev>
References: <67124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67124#pullrequestreview-277464483
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like they cut support for python2 with this release, we should freeze package

```
  ERROR: wsproto requires Python '>=3.6.1' but the running Python is 2.7.16
cannot build derivation '/nix/store/vji98zwjcqshi87p08hmmygkln1znc7n-env.drv': 1 dependencies couldn't be built
[6 built (1 failed), 3 copied (0.4 MiB), 0.1 MiB DL]
error: build of '/nix/store/vji98zwjcqshi87p08hmmygkln1znc7n-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67124
1 package failed to build:
python27Packages.wsproto

5 package were build:
mitmproxy python37Packages.fastapi python37Packages.starlette python37Packages.uvicorn python37Packages.wsproto```
