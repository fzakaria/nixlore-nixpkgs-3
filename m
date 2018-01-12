From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notbit: init at 2018-01-09
Date: Fri, 12 Jan 2018 16:12:26 +0000
Message-ID: <33682.r88526311@nixpkgs.nixlore.dev>
In-Reply-To: <33682@nixpkgs.nixlore.dev>
References: <33682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33682#pullrequestreview-88526311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
       ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [Makefile:566: ntb-mail-parser.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-notbit-2018-01-09.drv-0/source/src'
make[1]: *** [Makefile:377: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-notbit-2018-01-09.drv-0/source'
make: *** [Makefile:318: all] Error 2
builder for '/nix/store/0blhgan4vs752lsnci8jm5y6ln7zyzla-notbit-2018-01-09.drv' failed with exit code 2
error: build of '/nix/store/0blhgan4vs752lsnci8jm5y6ln7zyzla-notbit-2018-01-09.drv' failed
```
