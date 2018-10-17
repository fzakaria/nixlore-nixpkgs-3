From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Wed, 17 Oct 2018 04:46:22 +0000
Message-ID: <48286.c430488061@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430488061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=b487e30b-4088-4fa2-b278-15c8e1a24b76)

Attempted: pkgsCross.arduino-uno.hello

Partial log (click to expand)
```
                   close (fd);
                   ^~~~~
                   fclose
make[2]: *** [Makefile:1658: lib/localcharset.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-hello-2.10-avr.drv-0/hello-2.10'
make[1]: *** [Makefile:1878: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-hello-2.10-avr.drv-0/hello-2.10'
make: *** [Makefile:1413: all] Error 2
builder for '/nix/store/djcfv74bd24walc9z8kdnhf2qj5kz3f1-hello-2.10-avr.drv' failed with exit code 2
error: build of '/nix/store/djcfv74bd24walc9z8kdnhf2qj5kz3f1-hello-2.10-avr.drv' failed
```
