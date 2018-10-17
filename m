From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Wed, 17 Oct 2018 03:59:17 +0000
Message-ID: <48286.c430481440@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430481440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=75782cbe-3e36-4157-900b-fc7be7df1c40)

Attempted: pkgsCross.arduino-uno.hello

Partial log (click to expand)
```
                   close (fd);
                   ^~~~~
                   fclose
make[2]: *** [Makefile:1658: lib/localcharset.o] Error 1
make[2]: Leaving directory '/build/hello-2.10'
make[1]: *** [Makefile:1878: all-recursive] Error 1
make[1]: Leaving directory '/build/hello-2.10'
make: *** [Makefile:1413: all] Error 2
builder for '/nix/store/i61sx5li0lqaia39mb73mwm7xq97wwi3-hello-2.10-avr.drv' failed with exit code 2
error: build of '/nix/store/i61sx5li0lqaia39mb73mwm7xq97wwi3-hello-2.10-avr.drv' failed
```
