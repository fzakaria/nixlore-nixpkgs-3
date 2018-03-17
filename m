From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 3.0.0 -> 3.0.91
Date: Sat, 17 Mar 2018 13:26:26 +0000
Message-ID: <37245.c373920040@nixpkgs.nixlore.dev>
In-Reply-To: <37245@nixpkgs.nixlore.dev>
References: <37245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37245#issuecomment-373920040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37245&attempt_id=7de504ba-9ba0-4866-9961-32a67a034c82)

Attempted: weston

Partial log (click to expand)
```
[ 83%] Built target winpr-makecert
/build/FreeRDP-1.2.0-beta1-android9/libfreerdp/codec/progressive.c: In function 'progressive_process_tiles':
/build/FreeRDP-1.2.0-beta1-android9/libfreerdp/codec/progressive.c:1483:6: warning: 'status' may be used uninitialized in this function [-Wmaybe-uninitialized]
   if (status < 0)
      ^
make[1]: *** [CMakeFiles/Makefile2:1072: libfreerdp/CMakeFiles/freerdp.dir/all] Error 2
make: *** [Makefile:134: all] Error 2
builder for '/nix/store/6mi6yimpcdssajlc2qn8pbza42159zwl-freerdp-1.2.0-beta1+android9.drv' failed with exit code 2
cannot build derivation '/nix/store/aph2pnpkg09rvn8jnmbmjzqdsf4nd10k-weston-3.0.91.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/aph2pnpkg09rvn8jnmbmjzqdsf4nd10k-weston-3.0.91.drv' failed
```
