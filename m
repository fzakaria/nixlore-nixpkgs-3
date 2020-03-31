From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyarrow: remove dead code in preCheck, use pytestCheckHook
Date: Tue, 31 Mar 2020 00:50:05 +0000
Message-ID: <83747.r384331224@nixpkgs.nixlore.dev>
In-Reply-To: <83747@nixpkgs.nixlore.dev>
References: <83747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83747#pullrequestreview-384331224
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on master
```
https://github.com/NixOS/nixpkgs/pull/83747
2 packages failed to build:
python37Packages.ibis-framework python38Packages.ibis-framework

14 packages built:
python27Packages.awkward python27Packages.pyarrow python27Packages.uproot python27Packages.uproot-methods python37Packages.awkward python37Packages.google_cloud_bigquery python37Packages.pyarrow python37Packages.uproot python37Packages.uproot-methods python38Packages.awkward python38Packages.google_cloud_bigquery python38Packages.pyarrow python38Packages.uproot python38Packages.uproot-methods
```
```
[1 built (2 failed), 0.0 MiB DL]
error: build of '/nix/store/4dkgniwjcingq3pl2dwbzyxcvz8nv6gq-python3.7-ibis-framework-1.2.0.drv', '/nix/store/bvxl4cbsd1n4mahba5ji5cjpcn7s2vq2-python3.8-ibis-framework-1.2.0.drv' failed
[17:49:07] jon@jon-desktop /home/jon/projects/nixpkgs (master)
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
