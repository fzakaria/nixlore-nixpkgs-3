From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pylint-django: 2.0.13 -> 2.0.14
Date: Mon, 23 Mar 2020 17:27:58 +0000
Message-ID: <82973.r379658218@nixpkgs.nixlore.dev>
In-Reply-To: <82973@nixpkgs.nixlore.dev>
References: <82973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82973#pullrequestreview-379658218
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

prospector broken on master
```
  ERROR: No matching distribution found for pylint-django==2.0.12 (from prospector==1.2.0)
cannot build derivation '/nix/store/y9qg4wrf6np9zda472qza60lz14m3l5j-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/y9qg4wrf6np9zda472qza60lz14m3l5j-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/82973
1 package failed to build:
prospector

2 package built:
python37Packages.pylint-django python38Packages.pylint-django
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
