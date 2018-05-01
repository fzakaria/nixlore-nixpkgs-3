From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 17:32:12 +0000
Message-ID: <39790.c385733274@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385733274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=7619443c-c3b4-4bf9-be02-33344f1bfa3c)

Attempted: mailutils

Partial log (click to expand)
```
autom4te: /nix/store/150lnqswr6gmci3dy6j591jy71xcrfwq-gnum4-1.4.18/bin/m4 failed with exit status: 1
make[3]: *** [Makefile:1250: testsuite] Error 1
make[3]: Leaving directory '/build/mailutils-3.4/readmsg/tests'
make[2]: *** [Makefile:1115: check-am] Error 2
make[2]: Leaving directory '/build/mailutils-3.4/readmsg/tests'
make[1]: *** [Makefile:1208: check-recursive] Error 1
make[1]: Leaving directory '/build/mailutils-3.4/readmsg'
make: *** [Makefile:1173: check-recursive] Error 1
builder for '/nix/store/ajcvsyyprlkniqnsyz011q9zm674cn1h-mailutils-3.4.drv' failed with exit code 2
error: build of '/nix/store/ajcvsyyprlkniqnsyz011q9zm674cn1h-mailutils-3.4.drv' failed
```
