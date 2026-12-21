From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: 3.7.0 -> 3.8.0
Date: Mon, 21 Dec 2026 01:46:31 +0000
Message-ID: <605196.c7898936539@nixpkgs.nixlore.dev>
In-Reply-To: <605196@nixpkgs.nixlore.dev>
References: <605196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605196#issuecomment-7898936539
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221014631.spL7xalCzbP_zmH-d0_S_YDsU82_XY-UIAnSY-765_U@z>

```
 error: hash mismatch in fixed-output derivation '/nix/store/f7ablr6s6qjd3syw9id7gc7ipaavfa1h-millennium-typescript-deps-3.8.0.drv':
           specified: sha256-HrgEEmrBjirAkOv6v2qe3XWsNlNuCUOTbOkUfUuCRP4=
              got:    sha256-ompgpa7qZZ/bptjXjPienQ+vLhVl6KcZc7csgLDCoCA=
  error: Cannot build '/nix/store/lg8sg8xqsixxzkcvl5vvcachpysqx1la-millennium-3.8.0.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/js5slw33xi7n6xmb03mnvrgkcqvr6v4m-millennium-3.8.0
  error: Cannot build '/nix/store/v5gym06p3glbm2dn40x81mpk5yihya9h-steam-1.0.0.87-fhsenv-profile.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/311phkx0zzczmikm1mgvvyzcg83vacfd-steam-1.0.0.87-fhsenv-profile
  error: Cannot build '/nix/store/8527pnpv10n9vcj2pfyqlbf18lzxajp0-steam-1.0.0.87-fhsenv-rootfs.drv'.
         Reason: 2 dependencies failed.
         Output paths:
           /nix/store/yqhdx2dxa8mzm40jpvqsbxj8zwh94j55-steam-1.0.0.87-fhsenv-rootfs
  error: Cannot build '/nix/store/dji51xb816v4fb17kgv14813qv82h4xp-steam-1.0.0.87-bwrap.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/2q6d321b9r3waln627l4ii7gmakj5zvz-steam-1.0.0.87-bwrap
  error: Cannot build '/nix/store/lg8sg8xqsixxzkcvl5vvcachpysqx1la-millennium-3.8.0.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/js5slw33xi7n6xmb03mnvrgkcqvr6v4m-millennium-3.8.0
  error: Cannot build '/nix/store/jingy26rgjmc66kjjxsg75xlqghj2ani-steam-with-millennium-1.0.0.87.drv'.
         Reason: 2 dependencies failed.
         Output paths:
           /nix/store/vlpw6mj57mqz2l2wjjcy9hp92is7xm3n-steam-with-millennium-1.0.0.87
```
