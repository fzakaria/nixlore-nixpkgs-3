From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyarrow: fix test
Date: Sun, 29 Mar 2020 17:43:36 +0000
Message-ID: <83695.r383436484@nixpkgs.nixlore.dev>
In-Reply-To: <83695@nixpkgs.nixlore.dev>
References: <83695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83695#pullrequestreview-383436484
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
fixes broken build

```
[15 built (2 failed), 16 copied (181.0 MiB), 53.6 MiB DL]
error: build of '/nix/store/1dwsagj39kg7ny3b2fqyycpy9lc1988q-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/83695
2 package failed to build:
python37Packages.ibis-framework python38Packages.ibis-framework

14 package built:
python27Packages.awkward python27Packages.pyarrow python27Packages.uproot python27Packages.uproot-methods python37Packages.awkward python37Packages.google_cloud_bigquery python37Packages.pyarrow python37Packages.uproot python37Packages.uproot-methods python38Packages.awkward python38Packages.google_cloud_bigquery python38Packages.pyarrow python38Packages.uproot python38Packages.uproot-methods
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
