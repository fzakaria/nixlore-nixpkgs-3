From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrgcc: 5.4.0 -> 7.3.0
Date: Thu, 22 Mar 2018 18:45:46 +0000
Message-ID: <37633.c375417029@nixpkgs.nixlore.dev>
In-Reply-To: <37633@nixpkgs.nixlore.dev>
References: <37633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37633#issuecomment-375417029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37633&attempt_id=794961ab-ba35-4f8f-944a-1a594a834918)

Attempted: avrlibc

The following builds were skipped because they don't evaluate on x86_64-darwin: microscheme, avrdudess, simavr

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-avr-libc-2.0.0.drv-0/avr-libc-2.0.0/scripts'
make[1]: Entering directory '/private/tmp/nix-build-avr-libc-2.0.0.drv-0/avr-libc-2.0.0'
make[2]: Entering directory '/private/tmp/nix-build-avr-libc-2.0.0.drv-0/avr-libc-2.0.0'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-avr-libc-2.0.0.drv-0/avr-libc-2.0.0'
make[1]: Leaving directory '/private/tmp/nix-build-avr-libc-2.0.0.drv-0/avr-libc-2.0.0'
post-installation fixup
patching script interpreter paths in /nix/store/880vx4a7ahrfj9qrkx7n28r1gdmyl09q-avr-libc-2.0.0
/nix/store/880vx4a7ahrfj9qrkx7n28r1gdmyl09q-avr-libc-2.0.0/bin/avr-man: interpreter directive changed from " /bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
```
