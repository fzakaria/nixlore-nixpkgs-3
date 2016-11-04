From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install mezzanine for python35
Date: Fri, 04 Nov 2016 11:09:16 +0000
Message-ID: <19989.c258404839@nixpkgs.nixlore.dev>
In-Reply-To: <19989@nixpkgs.nixlore.dev>
References: <19989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19989#issuecomment-258404839
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, it works for `python33`:

``` sh
[14:07] igor@nixos-pc nixpkgs (master) $ nix-shell -I nixpkgs=~/nixpkgs -p python33Packages.mezzanine
[14:07] igor@nixos-pc nixpkgs (master) [nix-shell] % python3
Python 3.3.6 (default, Oct 12 2014, 07:03:57) 
[GCC 5.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import mezzanine
>>> from mezzanine import utils
>>> 
```
