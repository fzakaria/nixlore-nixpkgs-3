From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20180322 -> 20180422
Date: Mon, 23 Apr 2018 20:30:05 +0000
Message-ID: <39378.c383712279@nixpkgs.nixlore.dev>
In-Reply-To: <39378@nixpkgs.nixlore.dev>
References: <39378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39378#issuecomment-383712279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39378&attempt_id=8eda2ee1-ea51-4b3d-96e9-bcade547100b)

Attempted: parallel

Partial log (click to expand)
```
cannot build derivation '/nix/store/ksdpjw8parrj55qqfxk8ylbxg1lif2i3-developer_cmds-osx-10.11.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/r2ngl4rsiiapsflm0m7v6n2g854b2d62-libutil-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vpvjc4wjh5ph8n3kjv7pjhhivyv42v0c-Librpcsvc-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ariyvcyh07hyykgxai8q412d86cch03m-top-osx-10.11.6.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/4ilajiq6cngvxclnaqqqsxmy80rbrk6h-system_cmds-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/330lrmnc4xapik7qvy2ifn5x3cdygybx-top.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pzzlm70zkn2ghhamrvx28mdv1yz86ndb-sysctl.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vkd7c8shhxm1xl0g32ngvapdms8jqvwk-procps-compat.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/yg9yc06bnwrcjjasffbx9qh56aazf627-parallel-20180422.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/yg9yc06bnwrcjjasffbx9qh56aazf627-parallel-20180422.drv' failed
```
