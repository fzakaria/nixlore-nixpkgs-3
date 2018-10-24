From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3 is now python37 instead of python36
Date: Wed, 24 Oct 2018 14:49:03 +0000
Message-ID: <48768.c432689757@nixpkgs.nixlore.dev>
In-Reply-To: <48768@nixpkgs.nixlore.dev>
References: <48768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48768#issuecomment-432689757
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48768&attempt_id=047d1ab8-7c5d-41be-bf7f-932b568c34b3)

Attempted: python

Partial log (click to expand)
```
cannot build derivation '/nix/store/l5yxf7p7lvh2hxcjmngzjrimc84ixahm-python-2.7.15.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/34y018y4wj5xch6bfvl2jn72cxwb68w1-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/hw3m804zwzgfq3jz8qv26axb3xiv32f7-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/bjcd7039djchlff287nm00z7fcc5in3l-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9fc9pvfqnffg6fyl5yrhm179d4w6sqxx-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/34famp2vk784czlsfzj139y94ii8hqp6-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/05jxpplgs9r2cgf09gs5f1h3flaqhxrn-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/na5vdr8837h0ms2gjjm9xkl5kklp8wl7-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/535hajj15j97p11hhx5hp26w8s7wadav-python-2.7.15.drv': 14 dependencies couldn't be built
error: build of '/nix/store/535hajj15j97p11hhx5hp26w8s7wadav-python-2.7.15.drv' failed
```
