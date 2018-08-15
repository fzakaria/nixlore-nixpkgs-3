From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: fix CVE-2018-14567 & CVE-2018-14404
Date: Wed, 15 Aug 2018 22:28:31 +0000
Message-ID: <45086.c413358950@nixpkgs.nixlore.dev>
In-Reply-To: <45086@nixpkgs.nixlore.dev>
References: <45086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45086#issuecomment-413358950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45086&attempt_id=30434bf8-c418-4014-9db4-af2a45cae86b)

Attempted: libxml2

Partial log (click to expand)
```
cannot build derivation '/nix/store/gm6nzb9vdfglbnd4p3snjc2dhfz53ll4-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/nwz4dz77qd2jk85yijz54ss9350kg390-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/dz3pb9ip5rwqvxi30m3y1lqgj770qhj8-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/xxm8lzyfrwh4hc3vcqvsvb2qgq1hv99f-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/z7zysz0vihqp0l9dypycyvdz7v30p1xc-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/xb7vkmmvqbpz49h1dws0cmszxqxgy161-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5x9ib5wpbn7qzvdr83wpf3ma4q9gv2gw-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/n2l3077g9qbm9l635b9akx2qkdjzv3n0-python-2.7.15.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/70qv038hgx3v7vhig9z7wpwd95xknx4m-libxml2-2.9.8.drv': 5 dependencies couldn't be built
error: build of '/nix/store/70qv038hgx3v7vhig9z7wpwd95xknx4m-libxml2-2.9.8.drv' failed
```
