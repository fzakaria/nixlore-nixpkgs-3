From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.ase: 3.19.0 -> 3.19.1
Date: Mon, 06 Apr 2020 19:13:23 +0000
Message-ID: <84463.r388542227@nixpkgs.nixlore.dev>
In-Reply-To: <84463@nixpkgs.nixlore.dev>
References: <84463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84463#pullrequestreview-388542227
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
[11 built (2 failed), 75 copied (990.9 MiB), 207.4 MiB DL]
error: build of '/nix/store/8fwv5bj1f8xyhn0hrqmcbb2qnyi1jlxk-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/84463
4 packages failed to build:
python37Packages.dftfit python37Packages.lammps-cython python38Packages.dftfit python38Packages.lammps-cython

4 packages built:
python37Packages.ase python37Packages.boltztrap2 python38Packages.ase python38Packages.boltztrap2
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
