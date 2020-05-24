From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.spglib: 1.14.1.post0 -> 1.15.1
Date: Sun, 24 May 2020 18:09:27 +0000
Message-ID: <88751.c633269486@nixpkgs.nixlore.dev>
In-Reply-To: <88751@nixpkgs.nixlore.dev>
References: <88751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88751#issuecomment-633269486
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran succesfully
```
nix-shell -p 'python27.withPackages (ps: [ps.numpy])'
PYTHONPATH=/nix/store/f51birg6vqgq7pdrqk3nm4azvvl5qmhf-python2.7-spglib-1.15.1/lib/python2.7/site-packages/ python example.py
```
with example from [python-spglib](https://spglib.github.io/spglib/python-spglib.html#python-spglib)
