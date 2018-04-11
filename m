From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bepasty: make it a package again
Date: Wed, 11 Apr 2018 14:55:41 +0000
Message-ID: <38300.c380482346@nixpkgs.nixlore.dev>
In-Reply-To: <38300@nixpkgs.nixlore.dev>
References: <38300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38300#issuecomment-380482346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38300&attempt_id=e0b427f7-3364-4787-88cf-815e855b5f83)

Attempted: bepasty

Partial log (click to expand)
```
cannot build derivation '/nix/store/nzqckphzq2czj7x1d1w4z4ibmxmj9gbp-python2.7-cryptography-2.2.2.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/gap30p9qbhic6lhyb1nscns7bb1qyg3v-geckodriver-unstable-2018-02-24.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/kqw320qf86brzz2pbzdk786byq83m40i-python2.7-pyOpenSSL-17.5.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/p8bx957fxqzyz6ciabd2xxnpl979kwdv-python2.7-selenium-3.6.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/zvf8rblpvvdgyyl8js900kgavf13ihvb-python2.7-urllib3-1.22.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/mcsk10286pcwz249zsd2jwy7amvd2w36-python2.7-requests-2.18.4.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/ll4w9salcx65c7hlyi1n1c8b8rgg85jf-python2.7-Werkzeug-0.14.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/p1xq2am0f93wvwr2lkw19l6l78d81k5f-python2.7-Flask-0.12.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/wql0pzj11g7ks4h0jgriwy23k41csvdm-python2.7-bepasty-0.4.0.drv': 17 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wql0pzj11g7ks4h0jgriwy23k41csvdm-python2.7-bepasty-0.4.0.drv' failed
```
