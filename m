From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.7.5 -> 1.7.6
Date: Sat, 07 Apr 2018 21:16:15 +0000
Message-ID: <38555.c379499801@nixpkgs.nixlore.dev>
In-Reply-To: <38555@nixpkgs.nixlore.dev>
References: <38555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38555#issuecomment-379499801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38555&attempt_id=30d0b504-aa7a-4dba-abb6-ae1d9f9542f3)

Attempted: harfbuzz

Partial log (click to expand)
```
cannot build derivation '/nix/store/c0qm3jqdzk9mlg6hw9ap0mssfyx7cgc1-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/qyann91j9rcxz8x5nppn490b21jpbk2l-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/lp6sj4d58qxnggcysv6l0ywfq6xzilpw-libuv-1.19.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/x72zxr9k4hy4qj0mj1pqga4mgwbm2azh-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/flric8r9hfasr06g1s9krg8hfrf5hk53-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/g74ir1i9has082fckmn1w6lmnxcb6yhs-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/d7ca9yfjsm0mi6b919kasjw7lb30x74p-graphite2-1.3.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/7zc035vyysxy7fcjk169mmcsxqcxv6x9-cairo-1.14.10.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/y72f174vhrj4kihl17mx2b6is7dsiai6-harfbuzz-1.7.6.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y72f174vhrj4kihl17mx2b6is7dsiai6-harfbuzz-1.7.6.drv' failed
```
