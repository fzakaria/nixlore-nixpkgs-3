From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypy: 0.750 -> 0.761
Date: Mon, 06 Jan 2020 10:49:23 +0000
Message-ID: <77039.c571093723@nixpkgs.nixlore.dev>
In-Reply-To: <77039@nixpkgs.nixlore.dev>
References: <77039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77039#issuecomment-571093723
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review gives mi more errors here:

```
5 package failed to build:
python37Packages.algebraic-data-types python38Packages.algebraic-data-types python38Packages.git-revise python38Packages.ics python38Packages.pyls-mypy

14 package built:
git-revise mypy nix-pin python37Packages.ics python37Packages.pyls-mypy python37Packages.pynamodb python37Packages.pytest-mypy python37Packages.tatsu python38Packages.mypy python38Packages.pynamodb python38Packages.pytest-mypy python38Packages.tatsu thonny zfs-replicate
```

:thinking:
