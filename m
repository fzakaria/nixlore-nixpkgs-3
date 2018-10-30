From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Tue, 30 Oct 2018 19:11:27 +0000
Message-ID: <48286.c434432164@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-434432164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=50b0c890-6cad-4d5d-b3a5-76f1227c3b20)

Attempted: axoloti, dfu-programmer, gcc, newlib, qmk_firmware, teensy-loader-cli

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
builder for '/nix/store/n0jxmmxhdxzdbr8sxilmkrki5pb9yjbn-qmk_firmware-0.6.144.drv' failed with exit code 2
error: build of '/nix/store/bp1lnx8mwhbn1gs6dzp2vl3y5qw8psbb-axoloti-1.0.12-2.drv', '/nix/store/n0jxmmxhdxzdbr8sxilmkrki5pb9yjbn-qmk_firmware-0.6.144.drv' failed
```
