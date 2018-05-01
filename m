From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 17:46:07 +0000
Message-ID: <39790.c385737434@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385737434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=25e63f3a-3ba0-475e-8111-7cd9556a8542)

Attempted: mailutils

Partial log (click to expand)
```
autom4te: /nix/store/adrdk918jchws64y59x8fyvbw9qfmfl1-gnum4-1.4.18/bin/m4 failed with exit status: 1
make[3]: *** [Makefile:1250: testsuite] Error 1
make[3]: Leaving directory '/build/mailutils-3.4/readmsg/tests'
make[2]: *** [Makefile:1115: check-am] Error 2
make[2]: Leaving directory '/build/mailutils-3.4/readmsg/tests'
make[1]: *** [Makefile:1208: check-recursive] Error 1
make[1]: Leaving directory '/build/mailutils-3.4/readmsg'
make: *** [Makefile:1173: check-recursive] Error 1
builder for '/nix/store/j46zgnl6frs61226lhbi5mjrsa5jnswv-mailutils-3.4.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/j46zgnl6frs61226lhbi5mjrsa5jnswv-mailutils-3.4.drv' failed
```
