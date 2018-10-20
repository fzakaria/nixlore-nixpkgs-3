From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Sat, 20 Oct 2018 05:30:46 +0000
Message-ID: <48286.c431550840@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-431550840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=e0a01805-cae9-4679-8fb2-2e0df6ed6a72)

Attempted: avrdudess, dfu-programmer, gcc, newlib, opentx, qmk_firmware, stdenv

Partial log (click to expand)
```
Making z150_blackheart with keymap default                                                             [OK]
Making zeal60 with keymap default                                                                      [OK]
Making zeal65 with keymap default                                                                      [OK]
Making zen/rev1 with keymap default                                                                    [OK]
Making zen/rev1 with keymap default                                                                    [OK]
Making zlant with keymap default                                                                       [OK]
Make finished with errors
make: *** [Makefile:544: all:default] Error 1
builder for '/nix/store/mqmr0syag2p7ch8lddnnph5sjvhml8wc-qmk_firmware-0.6.144.drv' failed with exit code 2
error: build of '/nix/store/2rj8qpc4diy91cx0w2zn1dbwx8la3kqv-opentx-2.2.1.drv', '/nix/store/mqmr0syag2p7ch8lddnnph5sjvhml8wc-qmk_firmware-0.6.144.drv' failed
```
