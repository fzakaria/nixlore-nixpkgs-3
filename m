From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gsd: 1.7.0 -> 1.9.1
Date: Fri, 18 Oct 2019 15:52:07 +0000
Message-ID: <70064.c543807121@nixpkgs.nixlore.dev>
In-Reply-To: <70064@nixpkgs.nixlore.dev>
References: <70064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70064#issuecomment-543807121
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python38 broken due to pytest failure:
```
[1 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/sgnwpy2r915pvgnxansqqd9h6gmrcl38-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70064
1 package failed to build:
python38Packages.gsd

1 package were build:
python37Packages.gsd
```
