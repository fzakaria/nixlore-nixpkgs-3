From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome=5Fmplayer:_1.0.4_=E2=86=92_1.0.9?=
Date: Tue, 02 Jan 2018 08:17:08 +0000
Message-ID: <33314.r86092556@nixpkgs.nixlore.dev>
In-Reply-To: <33314@nixpkgs.nixlore.dev>
References: <33314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33314#pullrequestreview-86092556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
         ^~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:695: libgmtk_la-gmtk_common.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-gmtk-1.0.9.drv-0/source/src'
make[1]: *** [Makefile:548: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-gmtk-1.0.9.drv-0/source'
make: *** [Makefile:456: all] Error 2
builder for ‘/nix/store/dzrcvsa8pynsp1xb70w4yxjfmc5h13lk-gmtk-1.0.9.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/ca877v1vi0xjnm4g0j7iynqqvqg53cna-gnome-mplayer-1.0.9.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ca877v1vi0xjnm4g0j7iynqqvqg53cna-gnome-mplayer-1.0.9.drv’ failed
```
