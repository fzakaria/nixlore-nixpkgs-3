From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: Removed unneeded dependencies, update Lua to 5.3
Date: Mon, 05 Feb 2018 08:31:22 +0000
Message-ID: <25133.c363013892@nixpkgs.nixlore.dev>
In-Reply-To: <25133@nixpkgs.nixlore.dev>
References: <25133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25133#issuecomment-363013892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.25133&attempt_id=3067ace0-389c-45d4-98b7-ded944ee7fbf)

Partial log (click to expand)
```
g++: error: unrecognized command line option '-msse2'
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/modifier.cpp.o] Error 1
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
make[2]: *** [libs/lensfun/CMakeFiles/lensfun.dir/auxfun.cpp.o] Error 1
make[1]: *** [libs/lensfun/CMakeFiles/lensfun.dir/all] Error 2
make: *** [all] Error 2
builder for '/nix/store/c4acz90smx69s8arcksvaa38ygnsafyy-lensfun-0.3.2.drv' failed with exit code 2
cannot build derivation '/nix/store/wacll2zw76335cgc9ibndkrj6cvwm225-darktable-2.4.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wacll2zw76335cgc9ibndkrj6cvwm225-darktable-2.4.1.drv' failed
```
