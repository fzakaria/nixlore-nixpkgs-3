From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 0.11.5 -> 0.11.6
Date: Sat, 27 Oct 2018 17:23:08 +0000
Message-ID: <49288.c433639194@nixpkgs.nixlore.dev>
In-Reply-To: <49288@nixpkgs.nixlore.dev>
References: <49288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49288#issuecomment-433639194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49288&attempt_id=f5c03c86-2ced-472a-8850-4dcd918b97c7)

Attempted: rdkafka

Partial log (click to expand)
```
cannot build derivation '/nix/store/hw3m804zwzgfq3jz8qv26axb3xiv32f7-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/9dw9hgksib6i34yklzs985ywpx6586b4-source.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bjcd7039djchlff287nm00z7fcc5in3l-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9fc9pvfqnffg6fyl5yrhm179d4w6sqxx-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/34famp2vk784czlsfzj139y94ii8hqp6-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/05jxpplgs9r2cgf09gs5f1h3flaqhxrn-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/na5vdr8837h0ms2gjjm9xkl5kklp8wl7-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/535hajj15j97p11hhx5hp26w8s7wadav-python-2.7.15.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/ppigs44mradjx2mlsryk86d4phwirdjg-rdkafka-0.11.6.drv': 8 dependencies couldn't be built
error: build of '/nix/store/ppigs44mradjx2mlsryk86d4phwirdjg-rdkafka-0.11.6.drv' failed
```
