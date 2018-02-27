From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libebur128: 1.0.2 -> 1.2.4
Date: Tue, 27 Feb 2018 14:26:26 +0000
Message-ID: <35761.c368894937@nixpkgs.nixlore.dev>
In-Reply-To: <35761@nixpkgs.nixlore.dev>
References: <35761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35761#issuecomment-368894937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35761&attempt_id=68ff53db-100e-4d35-b080-f7efcefc9725)

Partial log (click to expand)
```
        __bos (__s), __fmt, __va_arg_pack ());
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/groove_static.dir/build.make:111: CMakeFiles/groove_static.dir/groove/file.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 25%] Building C object CMakeFiles/groove_static.dir/groove/global.c.o
make[1]: *** [CMakeFiles/Makefile2:328: CMakeFiles/groove_static.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for ‘/nix/store/c7ijsn6ydbwxg6r25mr03mgjrvjs4f4n-libgroove-4.3.0.drv’ failed with exit code 2
error: build of ‘/nix/store/c7ijsn6ydbwxg6r25mr03mgjrvjs4f4n-libgroove-4.3.0.drv’ failed
```
