From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.1.2 -> 0.2.0
Date: Thu, 12 Jul 2018 05:30:45 +0000
Message-ID: <43386.c404394068@nixpkgs.nixlore.dev>
In-Reply-To: <43386@nixpkgs.nixlore.dev>
References: <43386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43386#issuecomment-404394068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43386&attempt_id=52a12b92-efb9-472a-916f-e0c54b4b801b)

Attempted: openrct2

Partial log (click to expand)
```
/nix/store/qrddl3scmpl4fr55smvn5dfwkphwhbnq-SDL2-2.0.8-dev/include/SDL2/SDL_cpuinfo.h:63:5: error: "HAVE_IMMINTRIN_H" is not defined, evaluates to 0 [-Werror=undef]
 #if HAVE_IMMINTRIN_H && !defined(SDL_DISABLE_IMMINTRIN_H)
     ^~~~~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [CMakeFiles/openrct2.dir/build.make:128: CMakeFiles/openrct2.dir/src/openrct2-ui/UiContext.Linux.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:206: CMakeFiles/openrct2.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/gq05dlwn2qf3pns493s4bcj70x9pml8f-openrct2-0.2.0.drv' failed with exit code 2
error: build of '/nix/store/gq05dlwn2qf3pns493s4bcj70x9pml8f-openrct2-0.2.0.drv' failed
```
