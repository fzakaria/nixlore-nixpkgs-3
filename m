From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_wrapper: 1.1.8 -> 1.1.10
Date: Tue, 24 Mar 2020 18:05:35 +0000
Message-ID: <83167.r380570032@nixpkgs.nixlore.dev>
In-Reply-To: <83167@nixpkgs.nixlore.dev>
References: <83167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83167#pullrequestreview-380570032
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

sssd broken on master
```
  ERROR: System library pytalloc-util of version 2.1.13 not found, and bundling disabled
cannot build derivation '/nix/store/9da0mb2xny9qg69p4hqy6z8p1xffhafq-ldb-1.3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v9hha5i4ci27z0q6pvfg9mkwsyznmfg8-sssd-1.16.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pc2fzhx1qa8h2c9wgmimjbc8rxbvrd3l-autofs-5.1.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hxpcqp1fszyxils4vb2j9j8qx6b6cgyl-env.drv': 2 dependencies couldn't be built
[2 built (1 failed), 51 copied (116.1 MiB), 26.0 MiB DL]
error: build of '/nix/store/hxpcqp1fszyxils4vb2j9j8qx6b6cgyl-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/83167
2 package failed to build:
autofs5 sssd

1 package built:
nss_wrapper
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
