From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Sun, 21 Oct 2018 00:02:16 +0000
Message-ID: <48286.c431627433@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-431627433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=76ab2ac6-2bb1-4fee-98f4-557189ed3914)

Attempted: qmk_firmware

Partial log (click to expand)
```
Making zeal60 with keymap default                                                                      [OK]
Making zeal65 with keymap default                                                                      [OK]
Making zen/rev1 with keymap default                                                                    [OK]
Making zen/rev1 with keymap default                                                                    [OK]
Making zlant with keymap default                                                                       [OK]
make: *** [Makefile:544: all:default] Error 1
Make finished with errors

builder for '/nix/store/d5wmab3pgdzpq6s40kxmmbcxqrddm7g1-qmk_firmware-0.6.144.drv' failed with exit code 2
error: build of '/nix/store/d5wmab3pgdzpq6s40kxmmbcxqrddm7g1-qmk_firmware-0.6.144.drv' failed
```
