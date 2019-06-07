From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mtdutils: 1.5.2 -> 2.1.1
Date: Fri, 07 Jun 2019 08:57:11 +0000
Message-ID: <62805.c499810827@nixpkgs.nixlore.dev>
In-Reply-To: <62805@nixpkgs.nixlore.dev>
References: <62805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62805#issuecomment-499810827
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following during the build:

```
builder for '/nix/store/xfch0i7lz1dkcn0h6cr4gk85d06x3304-mtd-utils-2.1.0.drv' failed with exit code 2; last 6 log lines:
  unpacking sources
  unpacking source archive /nix/store/g1gzvibpd7n36hcgabwz3ggcj93mn38x-mtd-utils-2.1.0.tar.bz2
  source root is mtd-utils-2.1.0
  setting SOURCE_DATE_EPOCH to timestamp 1552495345 of file mtd-utils-2.1.0/include/stamp-h1
  patching sources
  sed: can't read common.mk: No such file or directory
cannot build derivation '/nix/store/hq8q9dn5v1hgq6n3xqambymjqr9lj4mv-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 63 copied (307.1 MiB), 69.3 MiB DL]
error: build of '/nix/store/hq8q9dn5v1hgq6n3xqambymjqr9lj4mv-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/62805
1 package failed to build:
mtdutils
```
