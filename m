From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: extracting package information from PyPI (WIP)
Date: Thu, 10 Dec 2015 13:50:36 +0000
Message-ID: <11587.c163624070@nixpkgs.nixlore.dev>
In-Reply-To: <11587@nixpkgs.nixlore.dev>
References: <11587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11587#issuecomment-163624070
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas indeed, the [Readme](https://github.com/garbas/pypi2nix#design) mentions the procedure.

What I am missing is how other Python packages fit in, and most importantly, how you would deal with packages for which you still do not know all dependencies (extension types e.g.).

An example is running `python setup.py bdist_wheel` when the package imports `numpy` in `setup.py`. If `numpy` is not available you cannot generate the wheel, right?

Yes, I will give it a try.
