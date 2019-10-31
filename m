From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonpackages.scikitimage: add missing dependency
Date: Thu, 31 Oct 2019 22:33:42 +0000
Message-ID: <72378.r310217479@nixpkgs.nixlore.dev>
In-Reply-To: <72378@nixpkgs.nixlore.dev>
References: <72378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72378#pullrequestreview-310217479
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are broken on master)
diff LGTM
does fix build

```
[13 built (3 failed), 439 copied (3412.2 MiB), 1316.4 MiB DL]
error: build of '/nix/store/ps9vnxga5vxbg1c3gysqkj6nn6w59xdc-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72378
1 package are marked as broken and were skipped:
python37Packages.imgaug

4 package failed to build:
python37Packages.rl-coach python37Packages.slicedimage python37Packages.starfish python37Packages.sunpy

8 package were build:
python37Packages.aplpy python37Packages.caffe python37Packages.dask-image python37Packages.datashader python37Packages.glymur python37Packages.image-match python37Packages.pims python37Packages.scikitimage
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
