From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zodb: fix compatibility with transaction 3.0
Date: Fri, 24 Jan 2020 22:02:19 +0000
Message-ID: <78443.r348250348@nixpkgs.nixlore.dev>
In-Reply-To: <78443@nixpkgs.nixlore.dev>
References: <78443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78443#pullrequestreview-348250348
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

failure related to python38Packages.zconfig
```
[2 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/xnr3j3i25gfil41kk7s0z5va7rzn5991-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78443
1 package failed to build:
python38Packages.zodb

2 package built:
python37Packages.zodb vulnix
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
