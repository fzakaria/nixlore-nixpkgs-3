From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8192eu: init at 4.4.1
Date: Thu, 22 Feb 2018 23:43:26 +0000
Message-ID: <35356.c367861218@nixpkgs.nixlore.dev>
In-Reply-To: <35356@nixpkgs.nixlore.dev>
References: <35356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35356#issuecomment-367861218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35356&attempt_id=3cc761f3-8d31-41f3-ad91-a9392b876298)

Partial log (click to expand)
```
make ARCH=aarch64 CROSS_COMPILE= -C /nix/store/nbjdljzarffv4l0h44ryc6vid472bzxc-linux-4.14.20-dev/lib/modules/4.14.20/build M=/build/source  modules
make[1]: Entering directory '/nix/store/nbjdljzarffv4l0h44ryc6vid472bzxc-linux-4.14.20-dev/lib/modules/4.14.20/build'
/nix/store/nbjdljzarffv4l0h44ryc6vid472bzxc-linux-4.14.20-dev/lib/modules/4.14.20/source/Makefile:632: arch/aarch64/Makefile: No such file or directory
make[3]: *** No rule to make target 'arch/aarch64/Makefile'.  Stop.
make[2]: *** [Makefile:146: sub-make] Error 2
make[1]: *** [Makefile:24: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/nbjdljzarffv4l0h44ryc6vid472bzxc-linux-4.14.20-dev/lib/modules/4.14.20/build'
make: *** [Makefile:1700: modules] Error 2
builder for '/nix/store/brszy7yksyl0qakp2n46jlb816cr9fq5-rtl8192eu-4.14.20-4.4.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/brszy7yksyl0qakp2n46jlb816cr9fq5-rtl8192eu-4.14.20-4.4.1.drv' failed
```
