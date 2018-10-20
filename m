From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Sat, 20 Oct 2018 22:02:18 +0000
Message-ID: <48286.c431621453@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-431621453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=256d4dba-8547-4955-b90f-6ea2324f5cc7)

Attempted: qmk_firmware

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
builder for '/nix/store/ncfy8l7ckdg57ybj76y84asl54ql5qz8-qmk_firmware-0.6.144.drv' failed with exit code 2
error: build of '/nix/store/ncfy8l7ckdg57ybj76y84asl54ql5qz8-qmk_firmware-0.6.144.drv' failed
```
