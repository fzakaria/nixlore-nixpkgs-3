From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Fri, 02 Nov 2018 09:54:44 +0000
Message-ID: <36948.c435327424@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-435327424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36948&attempt_id=5a1e26db-1e9d-48d0-863b-578fd3867b96)

Attempted: pkgsi686Linux.dejagnu

Partial log (click to expand)
```
cannot build derivation '/nix/store/46i4abslll9px32gdiqhmqy6g71qy794-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pph0yn3wla4idmy5rdrrfdvfqcrrnipz-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0wr8wi99cljhmjzk3hznym4ffra5vrk1-stdenv-linux.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/yfjcxdg24qf2drdibgpgq4bmkcy5l5nm-stdenv-linux.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/6bq22cai0890gnsnz0cl3579bjspyy88-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y5i5gcdp78c1fcqrdw4pw3zlfhxj1kp0-tcl-8.6.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/riy20wqr2jq9j1xvanwldlx48m5fcwmc-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9i0qyghb3pwv6nvcx2fp5jkhxhfaiasl-expect-5.45.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/x6ndlqzda010q1hf90yri3n6axdwzdm1-dejagnu-1.6.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/x6ndlqzda010q1hf90yri3n6axdwzdm1-dejagnu-1.6.1.drv' failed
```
