From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pyrsistent: 0.15.2 -> 0.15.4
Date: Wed, 02 Oct 2019 05:31:29 +0000
Message-ID: <69364.r296019944@nixpkgs.nixlore.dev>
In-Reply-To: <69364@nixpkgs.nixlore.dev>
References: <69364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69364#pullrequestreview-296019944
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (python2Packages.poetry is broken on master)
poetry seems to work

```
[5 built (1 failed), 24 copied (4.7 MiB), 1.2 MiB DL]
error: build of '/nix/store/8k0wnh3dig0j3plss8s8pqv74qjyx1sd-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69364
1 package failed to build:
python27Packages.poetry

3 package were build:
poetry python27Packages.pyrsistent python37Packages.pyrsistent
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
