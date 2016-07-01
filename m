From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tkinter problem on darwin
Date: Fri, 01 Jul 2016 14:11:07 +0000
Message-ID: <10667.c229957066@nixpkgs.nixlore.dev>
In-Reply-To: <10667@nixpkgs.nixlore.dev>
References: <10667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10667#issuecomment-229957066
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build of python27Packages.tkinter fails on nixpkgs master.

http://ipfsbin.xyz/#QmePDtMzqb6iGS6PQZsrqLwhXfU8rzTYXts2gNEeEMjcq3

with python3 i just get:
```
[nix-shell:~]$ python3 guitest.py
Traceback (most recent call last):
  File "guitest.py", line 1, in <module>
    import Tkinter
ImportError: No module named 'Tkinter'
```
there is no `python35Packages.tkinter`.
