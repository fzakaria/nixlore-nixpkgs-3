From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Sat, 20 Oct 2018 01:38:24 +0000
Message-ID: <48286.c431538373@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-431538373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=fba05647-53ce-4d38-bb03-06f9b0632146)

Attempted: avrdudess, dfu-programmer, gcc, newlib, opentx, qmk_firmware, stdenv

Partial log (click to expand)
```
Making vitamins_included/rev1 with keymap default                                                      [OK]
Making viterbi/rev1 with keymap default                                                                [OK]
Making viterbi/rev1 with keymap default                                                                [OK]
Making wavelet with keymap default                                                                     [OK]
Making whitefox with keymap default                                                                    [WARNINGS]
(Firmware size check does not yet support cortex-m4 microprocessors; skipping.)
Making wilba_tech/wt60_a with keymap default                                                           [OK]
Making wilba_tech/wt65_a with keymap default                                                           [OK]
building of '/nix/store/16nq0h56krjw96balhx2qh3k02yimdws-qmk_firmware-0.6.144.drv' timed out after 3600 seconds
error: build of '/nix/store/16nq0h56krjw96balhx2qh3k02yimdws-qmk_firmware-0.6.144.drv', '/nix/store/2rj8qpc4diy91cx0w2zn1dbwx8la3kqv-opentx-2.2.1.drv' failed
```
