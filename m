From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20170329-3.1 -> 20180525-3.1
Date: Wed, 06 Jun 2018 13:04:59 +0000
Message-ID: <41550.c395060982@nixpkgs.nixlore.dev>
In-Reply-To: <41550@nixpkgs.nixlore.dev>
References: <41550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41550#issuecomment-395060982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41550&attempt_id=bbf02604-dda5-4b37-9c2e-dcd6378a72a2)

Attempted: libedit

Partial log (click to expand)
```
building '/nix/store/9b7i6n85r58wc4hxs49w627x6flrc8ij-hook.drv'...
building '/nix/store/wqmf560djx97x9qsbqn9vgvynpb5czcx-bootstrap-stage1-stdenv-darwin.drv'...
building '/nix/store/crdww4abalagdpbw92dlj4z18jgg8gcv-CarbonHeaders-osx-10.6.2.drv'...
building '/nix/store/mnb56jjl2pl5m8bzmfrlvxpgncmnziw8-CommonCrypto-osx-10.11.6.drv'...
building '/nix/store/0f1h1vlzkjzfrg2jjq8ys58ccvjxbnfm-Csu-osx-10.11.6.drv'...
building '/nix/store/5j9sz3bbq7kdhzxp56fzr9xsm92gpc2w-Libinfo-osx-10.11.6.drv'...
building '/nix/store/4znkb1aiyavxn353nn8sq81rmi6cbwfd-Libm-osx-10.7.4.drv'...
building '/nix/store/j62gk6992gb7wm7lzsridmab2paf5qw7-Libnotify-osx-10.11.6.drv'...
building '/nix/store/vqxaaykcxq667sy35nhjahisys9blj29-Security-osx-10.9.5.drv'...
error: all build users are currently in use; consider creating additional users and adding them to the 'nixbld' group
```
