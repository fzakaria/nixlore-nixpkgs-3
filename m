From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: don't add HOSTCC to PATH during build
Date: Mon, 12 Feb 2018 20:54:54 +0000
Message-ID: <34882.c365058617@nixpkgs.nixlore.dev>
In-Reply-To: <34882@nixpkgs.nixlore.dev>
References: <34882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34882#issuecomment-365058617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34882&attempt_id=8c65db70-9035-46f3-8270-0c05f90cb3c1)

Partial log (click to expand)
```
  CC [M]  drivers/net/wireless/intersil/p54/fwio.o
  CC [M]  drivers/net/wireless/intersil/p54/txrx.o
  CC [M]  drivers/net/wireless/intersil/p54/main.o
  CC [M]  drivers/net/wireless/intersil/p54/led.o
  LD [M]  drivers/net/wireless/intersil/p54/p54common.o
  CC [M]  drivers/net/wireless/intersil/p54/p54usb.o
  CC [M]  drivers/net/wireless/intersil/p54/p54pci.o
  CC [M]  drivers/net/wireless/intersil/p54/p54spi.o
building of ‘/nix/store/asnxg3a5v33733lf7884xpxi0nlplz5g-linux-4.9.80.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/asnxg3a5v33733lf7884xpxi0nlplz5g-linux-4.9.80.drv’ failed
```
