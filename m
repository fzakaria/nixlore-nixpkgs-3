From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Python: interpreter changes and package updates
Date: Mon, 28 May 2018 13:18:41 +0000
Message-ID: <41177.c392524941@nixpkgs.nixlore.dev>
In-Reply-To: <41177@nixpkgs.nixlore.dev>
References: <41177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41177#issuecomment-392524941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41177&attempt_id=49bc0367-d227-429c-a208-1521243ea824)

Attempted: python

The following builds were skipped because they don't evaluate on x86_64-darwin: busybox

Partial log (click to expand)
```
cannot build derivation '/nix/store/gmrwvzv1bw7012f6zrycvd58gmxradzh-python-2.7.15.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/fkg25s6azcqrx6ckq0v70qz8q43ggvf5-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4azlamj6nijycwyzqycpvl71f3ia78v3-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/66yg6w5crh04v6s2g3859bzwiccsvbba-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/6j60v5b8cs7g33bsa1s72qhkahdxybdj-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jd9xb7lwas4xkyws8m13ynn9lz821rqg-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/n5c1sm0a3lg9sr9zmg6djl93xbndlpcy-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f70a8fnffw2gkypa089rihw85ni5al55-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/a4frgav02bkqngk23psf4kk0drff6a7i-python-2.7.15.drv': 15 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/a4frgav02bkqngk23psf4kk0drff6a7i-python-2.7.15.drv' failed
```
