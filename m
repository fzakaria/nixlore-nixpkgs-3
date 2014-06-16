From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-scipy doesn't register properly in python's searchpatch
Date: Mon, 16 Jun 2014 18:02:32 +0000
Message-ID: <528.c46212514@nixpkgs.nixlore.dev>
In-Reply-To: <528@nixpkgs.nixlore.dev>
References: <528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528#issuecomment-46212514
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `buldPythonPackage` and nix-shell works for me.
```
Python 2.7.6 (default, Apr 21 2014, 11:09:09) 
[GCC 4.8.2] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import scipy
>>> scipy
<module 'scipy' from '/nix/store/r9c2mkblijddnnxsrsiwbr8nz3s5d39c-python2.7-scipy-0.12.0/lib/python2.7/site-packages/scipy/__init__.pyc'>
>>> import numpy
>>> numpy
<module 'numpy' from '/nix/store/rwbyxjpr32jgzpl8b354kz1rj49dyvrx-python2.7-numpy-1.7.1/lib/python2.7/site-packages/numpy/__init__.pyc'>
>>> 
```
Can you describe exact steps?
