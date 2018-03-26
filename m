From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: fix missing include
Date: Mon, 26 Mar 2018 20:54:51 +0000
Message-ID: <37892.c376308413@nixpkgs.nixlore.dev>
In-Reply-To: <37892@nixpkgs.nixlore.dev>
References: <37892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37892#issuecomment-376308413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37892&attempt_id=1a27bfc3-99cc-4eef-b450-3ca8d7456473)

Attempted: virglrenderer, qemu_test

Partial log (click to expand)
```
                  ^~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [Makefile:455: libusbredirhost_la-usbredirhost.lo] Error 1
make[2]: Leaving directory '/build/usbredir-0.7.1/usbredirhost'
make[1]: *** [Makefile:405: all-recursive] Error 1
make[1]: Leaving directory '/build/usbredir-0.7.1'
make: *** [Makefile:337: all] Error 2
builder for '/nix/store/i961ay8v9p8zvspfif1wrn57rkj81gp5-usbredir-0.7.1.drv' failed with exit code 2
cannot build derivation '/nix/store/g02fcf0d7ni3nvyb41qaic99i65w44fg-qemu-host-cpu-only-for-vm-tests-2.11.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/g02fcf0d7ni3nvyb41qaic99i65w44fg-qemu-host-cpu-only-for-vm-tests-2.11.1.drv' failed
```
