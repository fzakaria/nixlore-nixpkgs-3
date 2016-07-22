From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-webkit
Date: Fri, 22 Jul 2016 12:04:24 +0000
Message-ID: <16199.c234526508@nixpkgs.nixlore.dev>
In-Reply-To: <16199@nixpkgs.nixlore.dev>
References: <16199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16199#issuecomment-234526508
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is also the reason why `anaconda-mode` doesn't work for me:
```
Traceback (most recent call last):
  File "<string>", line 3, in <module>
ImportError: No module named pkg_resources
Traceback (most recent call last):
  File "<string>", line 2, in <module>
ImportError: No module named pip
```
I tried to add those packages (e.g. `pythonPackages.pip` and `pythonPackages.setuptools`) to my system profile and/or the emacsWithPackages derivation but it still doesn't work for me.
