From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valentina: init at 0.6.0.0a
Date: Sun, 04 Mar 2018 20:48:07 +0000
Message-ID: <35473.c370262625@nixpkgs.nixlore.dev>
In-Reply-To: <35473@nixpkgs.nixlore.dev>
References: <35473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35473#issuecomment-370262625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35473&attempt_id=cff221b0-b591-4249-a51a-828d05e89acd)

Partial log (click to expand)
```
make[3]: Entering directory '/private/tmp/nix-build-valentina-0.6.0.0a.drv-0/hg-archive/src/app/tape'
make[3]: *** No rule to make target '/nix/store/7z59q30va8aaansxh7bv74hcsl3csnl9-qtbase-5.10.1/translations/qtbase_ru.qm', needed by 'bin/tape.app/Contents/Resources/translations/ru_RU.lproj/qtbase_ru.qm'.  Stop.
make[3]: Leaving directory '/private/tmp/nix-build-valentina-0.6.0.0a.drv-0/hg-archive/src/app/tape'
make[2]: *** [Makefile:46: sub-tape-make_first] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-valentina-0.6.0.0a.drv-0/hg-archive/src/app'
make[1]: *** [Makefile:71: sub-app-make_first] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-valentina-0.6.0.0a.drv-0/hg-archive/src'
make: *** [Makefile:45: sub-src-make_first] Error 2
builder for '/nix/store/f2rzjyg59lwk6aq1n46xpkf8dii58ciz-valentina-0.6.0.0a.drv' failed with exit code 2
error: build of '/nix/store/f2rzjyg59lwk6aq1n46xpkf8dii58ciz-valentina-0.6.0.0a.drv' failed
```
