From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.50 -> 2.0.51
Date: Sun, 01 Apr 2018 00:17:43 +0000
Message-ID: <38271.c377732954@nixpkgs.nixlore.dev>
In-Reply-To: <38271@nixpkgs.nixlore.dev>
References: <38271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38271#issuecomment-377732954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38271&attempt_id=9a3448d6-2300-48c9-96f0-16de47a09958)

Attempted: anki

Partial log (click to expand)
```
vidix/pci_dev_ids.c:9:33: warning: 'dev_lst_001a' defined but not used [-Wunused-const-variable=]
 static const struct device_id_s dev_lst_001a[] = {
                                 ^~~~~~~~~~~~
vidix/pci_dev_ids.c:6:33: warning: 'dev_lst_0000' defined but not used [-Wunused-const-variable=]
 static const struct device_id_s dev_lst_0000[] = {
                                 ^~~~~~~~~~~~
builder for '/nix/store/z035p9zhzr3mwmb6a95gzh4rj9rjgl1y-mplayer-1.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/brl90wihsh72rb23frppgnrkpi8d8ds1-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/18z9c0hhw3kc0qy2dvhqavfx0xb4npb7-anki-2.0.51.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/18z9c0hhw3kc0qy2dvhqavfx0xb4npb7-anki-2.0.51.drv' failed
```
