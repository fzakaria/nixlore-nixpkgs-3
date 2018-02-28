From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_wrapper: 1.0.3 -> 1.1.3
Date: Wed, 28 Feb 2018 02:23:08 +0000
Message-ID: <35927.c369098838@nixpkgs.nixlore.dev>
In-Reply-To: <35927@nixpkgs.nixlore.dev>
References: <35927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35927#issuecomment-369098838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35927&attempt_id=aac62719-9f13-48e5-80d1-89b1926f0602)

Partial log (click to expand)
```
/tmp/nix-build-nss_wrapper-1.1.3.drv-0/nss_wrapper-1.1.3/src/nss_wrapper.c:364:15: warning: type specifier missing, defaults to 'int' [-Wimplicit-int]
        NSS_STATUS (*_nss_getgrent_r)(struct group *result, char *buffer,
                     ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
10 warnings and 20 errors generated.
make[2]: *** [src/CMakeFiles/nss_wrapper.dir/build.make:63: src/CMakeFiles/nss_wrapper.dir/nss_wrapper.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:86: src/CMakeFiles/nss_wrapper.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/3955a67g2dkpwqm96qz09y55rk2pvmp9-nss_wrapper-1.1.3.drv' failed with exit code 2
error: build of '/nix/store/3955a67g2dkpwqm96qz09y55rk2pvmp9-nss_wrapper-1.1.3.drv' failed
```
