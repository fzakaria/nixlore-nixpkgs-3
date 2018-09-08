From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Sat, 08 Sep 2018 22:04:57 +0000
Message-ID: <45925.c419675830@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-419675830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45925&attempt_id=d08d780a-8acb-46e5-a076-d7f06464e357)

Attempted: python37Packages.pyslurm

Partial log (click to expand)
```
ALL DONE (1/4)
ALL DONE (2/4)
FAILED (3/4)
ALL DONE (3/4)
ALL DONE (0/4)
Errors for shards 3
ALL DONE
builder for '/nix/store/qp9kcqj18id2yv7s5b5f8d8y4pgp77i5-python3.7-Cython-0.28.3.drv' failed with exit code 1
cannot build derivation '/nix/store/qxg5pri882q5g2r6qd8q15zhs4916w7h-python3.7-pyslurm-20180908.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qxg5pri882q5g2r6qd8q15zhs4916w7h-python3.7-pyslurm-20180908.drv' failed
```
