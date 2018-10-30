From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Tue, 30 Oct 2018 18:03:09 +0000
Message-ID: <48286.c434408523@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-434408523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=df95eff8-f8a2-45ee-9fa8-ddf6c5cc353c)

Attempted: axoloti, dfu-programmer, gcc, newlib, qmk_firmware, teensy-loader-cli

Partial log (click to expand)
```
Making zeal60 with keymap default                                                                      [OK]
Making zeal65 with keymap default                                                                      [OK]
Making zen/rev1 with keymap default                                                                    [OK]
Making zen/rev1 with keymap default                                                                    [OK]
Making zlant with keymap default                                                                       [OK]
make: *** [Makefile:544: all:default] Error 1
Make finished with errors

builder for '/nix/store/wy6nxg0j9lhq64b8ad6nsaz8a1llml63-qmk_firmware-0.6.144.drv' failed with exit code 2
error: build of '/nix/store/nwmnccq9dpdgy6qdw6l5j85124zl131p-axoloti-1.0.12-2.drv', '/nix/store/wy6nxg0j9lhq64b8ad6nsaz8a1llml63-qmk_firmware-0.6.144.drv' failed
```
