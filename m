From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.0-rc3 -> 2019-04-01
Date: Wed, 03 Apr 2019 03:34:43 +0000
Message-ID: <58795.c479322110@nixpkgs.nixlore.dev>
In-Reply-To: <58795@nixpkgs.nixlore.dev>
References: <58795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58795#issuecomment-479322110
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash seems to be wrong:

```
unpacking source archive /tmp/nix-build-source.drv-0/bd15ac764fb8fe1995d3b2f6c8ddb643447d92aa.tar.gz
hash mismatch in fixed-output derivation '/nix/store/95kgb5385slphkbwx1246kk4ikzqyvzc-source':
  wanted: sha256:198ihsm890cng5sfbrbvf01cmxvawi06pnhcn0b9ycpskf595i3b
  got:    sha256:194yjl270r6cwhiv6hb5mc5r74kwhr55p2y0ys4hzryn35lgrvl4
cannot build derivation '/nix/store/gry498msxg1sn2ic1xapffrd0wcvlx59-zfs-kernel-unstable-2019-04-01-5.0.5.drv': 1 dependencies couldn't be built
```
