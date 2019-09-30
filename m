From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.aniso8601: 7.0.0 -> 8.0.0
Date: Mon, 30 Sep 2019 18:20:11 +0000
Message-ID: <69793.r295162322@nixpkgs.nixlore.dev>
In-Reply-To: <69793@nixpkgs.nixlore.dev>
References: <69793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69793#pullrequestreview-295162322
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does appear to cause a regression in the WSME package, builds on master

```
[8 built (1 failed), 107 copied (147.5 MiB), 30.7 MiB DL]
error: build of '/nix/store/zapg96y8whnd8bgbvvsbzdv1zsz6x7j4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69793
1 package failed to build:
python27Packages.WSME

7 package were build:
flexget python27Packages.aniso8601 python27Packages.flask-restful python27Packages.flask-restplus python37Packages.aniso8601 python37Packages.flask-restful python37Packages.flask-restplus
```
