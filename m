From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install GCC on OSX
Date: Fri, 12 Feb 2016 17:37:47 +0000
Message-ID: <12836.c183424358@nixpkgs.nixlore.dev>
In-Reply-To: <12836@nixpkgs.nixlore.dev>
References: <12836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12836#issuecomment-183424358
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Actually, after building for 1h30, it failed with:

```
make[1]: Leaving directory '/private/var/folders/1t/88tpkbl51430cb1mzy3tx92w0000gn/T/nix-build-gcc-4.9.3.drv-0/build'
Makefile:18495: recipe for target 'bootstrap' failed
make: *** [bootstrap] Error 2
builder for ‘/nix/store/2wvjjzyz1dra1hk5dgs0ia99mnp7w6yz-gcc-4.9.3.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/r4fddgzjjm62h79kx34lv9w2d2imgpql-gcc-wrapper-4.9.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/r4fddgzjjm62h79kx34lv9w2d2imgpql-gcc-wrapper-4.9.3.drv’ failed
/Users/yves/.nix-profile/bin/nix-shell: failed to build all dependencies
```
