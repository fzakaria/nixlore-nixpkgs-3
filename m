From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.10 -> 1.10.1
Date: Fri, 30 Mar 2018 00:34:13 +0000
Message-ID: <38076.c377412470@nixpkgs.nixlore.dev>
In-Reply-To: <38076@nixpkgs.nixlore.dev>
References: <38076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38076#issuecomment-377412470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38076&attempt_id=de54c37c-35d8-432c-9466-87826d580c87)

Attempted: go

Partial log (click to expand)
```
cannot build derivation '/nix/store/5swa2hflqr22z12gdy03zw6h29k4mixv-python2.7-execnet-1.4.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/nj1vahkyyhn8mh630ghmmk3gy0cblki9-python2.7-hg-git-0.8.11.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/xmvmyjqp5hp81pn245cqdwcdy5wi174n-python2.7-pytest-xdist-1.22.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/98vmxd6l7qrhl6h1ddxdldsnxb4lkjlj-mercurial-4.5.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/palfzq4m2cy74lwcznd3viddbrkybw75-python2.7-hypothesis-3.45.2.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/mcn096qg4j0kjjhcs2ch8r2cjix81a6w-python2.7-cryptography-2.1.4.drv': 22 dependencies couldn't be built
cannot build derivation '/nix/store/d2dahz1hi2jlin2cir6cnplifpn4r1sc-python2.7-paramiko-2.1.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/pwlkmlcixk4fzjljq36whs9jc1wkpghk-bazaar-2.7.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/2wvzsmphb2baxhzhmspll9w2ywgkh21p-go-1.10.1.drv': 21 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2wvzsmphb2baxhzhmspll9w2ywgkh21p-go-1.10.1.drv' failed
```
