From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.peewee: 3.11.1 -> 3.11.2
Date: Wed, 23 Oct 2019 16:31:32 +0000
Message-ID: <71831.r306027861@nixpkgs.nixlore.dev>
In-Reply-To: <71831@nixpkgs.nixlore.dev>
References: <71831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71831#pullrequestreview-306027861
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failure is unrelated python38 issue)

```
[5 built (3 failed), 12 copied (31.2 MiB), 12.0 MiB DL]
error: build of '/nix/store/3av3n6wyzxf5cjd77v9v5v3ad18r931n-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71831
1 package failed to build:
python38Packages.peewee

4 package were build:
cozy python27Packages.peewee python37Packages.peewee sqlite-web
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
