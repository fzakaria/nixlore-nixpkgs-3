From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arrow-cpp: 0.15.1 -> 0.16.0
Date: Sun, 16 Feb 2020 00:54:08 +0000
Message-ID: <79817.r359374004@nixpkgs.nixlore.dev>
In-Reply-To: <79817@nixpkgs.nixlore.dev>
References: <79817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79817#pullrequestreview-359374004
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

failures are broken on master
```
[15 built (4 failed), 0.0 MiB DL]
error: build of '/nix/store/fqr9xrpbj4qysrkml9v8b72haa4fc759-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79817
4 package failed to build:
python37Packages.google_cloud_bigquery python37Packages.ibis-framework python38Packages.google_cloud_bigquery python38Packages.ibis-framework

16 package built:
arrow-cpp python27Packages.awkward python27Packages.pyarrow python27Packages.pytest-lazy-fixture python27Packages.uproot python27Packages.uproot-methods python37Packages.awkward python37Packages.pyarrow python37Packages.pytest-lazy-fixture python37Packages.uproot python37Packages.uproot-methods python38Packages.awkward python38Packages.pyarrow python38Packages.pytest-lazy-fixture python38Packages.uproot python38Packages.uproot-methods
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
