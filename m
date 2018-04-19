From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Thu, 19 Apr 2018 18:28:03 +0000
Message-ID: <39125.c382835669@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-382835669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=6d84d3a3-275b-4e09-b5f4-f41903c12896)

Attempted: saga, saga_2_3_2

Partial log (click to expand)
```
/build/hdf-4.2.13/hdf/src/hproto.h:1960:18: error: unknown type name 'int32'; did you mean 'int'?
                 (int32 vkey, const uint8  buf[], int32 nelt, int32 interlace);
                  ^~~~~
                  int
/build/hdf-4.2.13/hdf/src/hfile.h:483:60: error: unknown type name 'int32'; did you mean 'int'?
building of '/nix/store/i5jnsjnjf02gn92g3k89z9khb58wg2s4-hdf-4.2.13.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/w0d728049lfwcb21wvni4i10r9yyr9fd-gdal-2.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wzhnns1xvi1aqacjvczsiw1v056di88k-saga-2.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xyrn77p2rvy4p9w8djl2d6833d5sw1wf-saga-6.3.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wzhnns1xvi1aqacjvczsiw1v056di88k-saga-2.3.2.drv', '/nix/store/xyrn77p2rvy4p9w8djl2d6833d5sw1wf-saga-6.3.0.drv' failed
```
