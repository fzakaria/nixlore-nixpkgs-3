From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.zict: 0.1.4 -> 1.0.0
Date: Tue, 20 Aug 2019 21:51:32 +0000
Message-ID: <67121.r277461104@nixpkgs.nixlore.dev>
In-Reply-To: <67121@nixpkgs.nixlore.dev>
References: <67121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67121#pullrequestreview-277461104
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (2 packages broken on master)
diff LGTM

```
[8 built (2 failed), 2 copied (0.5 MiB), 0.5 MiB DL]
error: build of '/nix/store/imvf8w6chiqxmcmp62460naj33yrwaxg-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67121
2 package failed to build:
python37Packages.datashader python37Packages.streamz

7 package were build:
python27Packages.zict python37Packages.dask-jobqueue python37Packages.dask-mpi python37Packages.dask-xgboost python37Packages.distributed python37Packages.stumpy python37Packages.zict
```
actually surprised that none of the dependencies had an upper bound...

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
