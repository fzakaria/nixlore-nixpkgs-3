From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Mon, 05 Mar 2018 05:02:10 +0000
Message-ID: <35513.c370310523@nixpkgs.nixlore.dev>
In-Reply-To: <35513@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#issuecomment-370310523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35513&attempt_id=6dcf436e-fac9-4cc5-a1c0-80e059b24771)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/4h31lwyfzzjf713z932bbn4w48yifgq1-epiphany-3.26.4.drv’: 19 dependencies couldn't be built
cannot build derivation ‘/nix/store/n93pdyiqb4kgcqr5c36v5vnwjbgfrylx-gnome-online-accounts-3.26.2.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/qv6y6mw41vw8j3szs0kg3mmd98k1c47q-gnome-control-center-3.26.2.drv’: 31 dependencies couldn't be built
cannot build derivation ‘/nix/store/00v6g7shi1n7i3mnyn6m8mz9gqmkyr6m-libgdata-0.17.9.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/xny8pnm7kcafnm10r5jg5xaqv78xbgri-evolution-data-server-3.26.3.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/nh32x4a1z43hjwxf0sgcwfg9dwv0qv3y-gnome-shell-3.26.2.drv’: 39 dependencies couldn't be built
cannot build derivation ‘/nix/store/cxvnj50jqjf02zcdvkbzrjaklh94zchg-tracker-miners-2.0.3.drv’: 13 dependencies couldn't be built
cannot build derivation ‘/nix/store/6xrr2pkfqcbbpysl1225zq5h1fgibc2r-nautilus-3.26.2.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/z6jz0ds0as41znvp5z1748fw5mxa0xpc-deja-dup-36.3.drv’: 12 dependencies couldn't be built
error: build of ‘/nix/store/4h31lwyfzzjf713z932bbn4w48yifgq1-epiphany-3.26.4.drv’, ‘/nix/store/nh32x4a1z43hjwxf0sgcwfg9dwv0qv3y-gnome-shell-3.26.2.drv’, ‘/nix/store/z6jz0ds0as41znvp5z1748fw5mxa0xpc-deja-dup-36.3.drv’ failed
```
