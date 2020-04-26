From: "Nos-" <Nos-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD fails to build due to a missing file
Date: Sun, 26 Apr 2020 11:53:46 +0000
Message-ID: <81220.c619537382@nixpkgs.nixlore.dev>
In-Reply-To: <81220@nixpkgs.nixlore.dev>
References: <81220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81220#issuecomment-619537382
X-GitHub-Login: Nos-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, does it work again?
I tried to install freecad on NixOS 20.03 and got the following error message:

```
$ sudo nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
error: Package ‘pyside2-5.12.3’ in /nix/store/i30lxs79vw0mxwcw8yv3z6v3wb6k29ji-nixos-20.03.1445.95b9c99f6d0/nixos/pkgs/development/python-modules/pyside2/default.nix:33 is marked as broken, refusing to evaluate.
```
