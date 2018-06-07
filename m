From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.autograd: init at 1.2
Date: Thu, 07 Jun 2018 03:01:58 +0000
Message-ID: <41558.c395277610@nixpkgs.nixlore.dev>
In-Reply-To: <41558@nixpkgs.nixlore.dev>
References: <41558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41558#issuecomment-395277610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41558&attempt_id=c07c0ae8-9735-48de-9da3-6b0bab4d6b4f)

Attempted: python3.pkgs.autograd, python2.pkgs.autograd

Partial log (click to expand)
```
Requirement already satisfied: numpy>=1.12 in /nix/store/jsildbay8mxa92jiq93pm06awh8f7qaw-python3.6-numpy-1.14.3/lib/python3.6/site-packages (from autograd==1.2) (1.14.3)
Requirement already satisfied: future>=0.15.2 in /nix/store/k2wacba8h54kz5fszbiymy2mdi4kfp03-python3.6-future-0.16.0/lib/python3.6/site-packages (from autograd==1.2) (0.16.0)
patching script interpreter paths in /nix/store/v0hd3s7pck3v6p6bm2yfnx1rk8r941rb-python2.7-autograd-1.2
Installing collected packages: autograd
Successfully installed autograd-1.2
/private/tmp/nix-build-python3.6-autograd-1.2.drv-0/autograd-1.2
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lf33lpi871xlwf545082yhmgvhn96c1s-python3.6-autograd-1.2/lib
patching script interpreter paths in /nix/store/lf33lpi871xlwf545082yhmgvhn96c1s-python3.6-autograd-1.2
```
