From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 4.0.0 -> 5.0.0
Date: Thu, 30 Aug 2018 17:28:15 +0000
Message-ID: <45798.c417401343@nixpkgs.nixlore.dev>
In-Reply-To: <45798@nixpkgs.nixlore.dev>
References: <45798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45798#issuecomment-417401343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45798&attempt_id=bd217398-d26f-423e-b882-12922b42e019)

Attempted: weston

Partial log (click to expand)
```
  ULONG_PTR p1m = (ULONG_PTR) p1;
                  ^
/build/FreeRDP-1.2.0-beta1-android9/libfreerdp/primitives/prim_copy.c:58:18: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]
  ULONG_PTR p2m = (ULONG_PTR) p2;
                  ^
make[1]: *** [CMakeFiles/Makefile2:1072: libfreerdp/CMakeFiles/freerdp.dir/all] Error 2
make: *** [Makefile:134: all] Error 2
builder for '/nix/store/x6xqa1bb35c0phs3rs8fm7kq0mkqsfws-freerdp-1.2.0-beta1+android9.drv' failed with exit code 2
cannot build derivation '/nix/store/xcldix2wddchv3mdjcvhhq198ygqim1i-weston-5.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xcldix2wddchv3mdjcvhhq198ygqim1i-weston-5.0.0.drv' failed
```
