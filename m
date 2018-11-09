From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_wrapper: 1.1.3 -> 1.1.5
Date: Fri, 09 Nov 2018 14:15:25 +0000
Message-ID: <50023.c437371688@nixpkgs.nixlore.dev>
In-Reply-To: <50023@nixpkgs.nixlore.dev>
References: <50023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50023#issuecomment-437371688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50023&attempt_id=454d2b35-bfab-49af-a9b0-ab163cc30086)

Attempted: nss_wrapper

Partial log (click to expand)
```
/tmp/nix-build-nss_wrapper-1.1.5.drv-0/nss_wrapper-1.1.5/src/nss_wrapper.c:380:15: warning: type specifier missing, defaults to 'int' [-Wimplicit-int]
        NSS_STATUS (*_nss_getgrent_r)(struct group *result, char *buffer,
                     ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
10 warnings and 20 errors generated.
make[2]: *** [src/CMakeFiles/nss_wrapper.dir/build.make:63: src/CMakeFiles/nss_wrapper.dir/nss_wrapper.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:91: src/CMakeFiles/nss_wrapper.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/h85ydsi4ls044wqzqp3yg65xxfaj2qla-nss_wrapper-1.1.5.drv' failed with exit code 2
error: build of '/nix/store/h85ydsi4ls044wqzqp3yg65xxfaj2qla-nss_wrapper-1.1.5.drv' failed
```
