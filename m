From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Tue, 30 Oct 2018 19:32:43 +0000
Message-ID: <48286.c434438928@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-434438928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=51601804-6b44-4b7a-ad61-3873050ff15c)

Attempted: dfu-programmer, gcc, newlib, qmk_firmware, teensy-loader-cli

The following builds were skipped because they don't evaluate on aarch64-linux: axoloti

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
builder for '/nix/store/9mmwbcrfr0yk02097ymc60ag4smk4h22-qmk_firmware-0.6.144.drv' failed with exit code 2
error: build of '/nix/store/9mmwbcrfr0yk02097ymc60ag4smk4h22-qmk_firmware-0.6.144.drv' failed
```
