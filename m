From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Sun, 25 Feb 2018 03:43:00 +0000
Message-ID: <35513.c368280605@nixpkgs.nixlore.dev>
In-Reply-To: <35513@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#issuecomment-368280605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35513&attempt_id=bcb7b044-af00-4f6f-b7ac-b0c6e105816c)

Partial log (click to expand)
```
[ 18%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/runtime/StringPrototype.cpp.o
building of ‘/nix/store/ym22g7jqip8lnbp8zgp06b086x4ch69s-webkitgtk-2.18.6.drv’ timed out after 3600 seconds
cannot build derivation ‘/nix/store/qyy9yxb58n9vyzkh14lqvmhdp9pzc52b-epiphany-3.26.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zsn36q98kdg63bg3ykmfaf0kzg6l69as-gnome-online-accounts-3.26.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/nr0s8l0kqb18vqq0idkpvaf8wvj22s75-libgdata-0.17.9.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/28q8b78nyxg1nr8pmd3f54ar7hzaza89-evolution-data-server-3.26.3.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/pard7damsqw9zjdbq51q2ginrlihb0ds-tracker-miners-2.0.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/d54c11s8addygjwwc3v92abb2pzlbiim-nautilus-3.26.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/pv8yc8gd1k1zz7yzyhkkzb5h50ckadcx-deja-dup-36.3.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/pv8yc8gd1k1zz7yzyhkkzb5h50ckadcx-deja-dup-36.3.drv’, ‘/nix/store/qyy9yxb58n9vyzkh14lqvmhdp9pzc52b-epiphany-3.26.4.drv’ failed
```
