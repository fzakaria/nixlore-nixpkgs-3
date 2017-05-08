From: "javier-martinez-palmer" <javier-martinez-palmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to install pyside with nix on osx sierra
Date: Mon, 08 May 2017 18:12:37 +0000
Message-ID: <25619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25619
X-GitHub-Login: javier-martinez-palmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

pyside is not compiling for pythin2.7

### Steps to reproduce

I am new to nix, but got it working for imagemagick and other packages. 
I got python, pip and wheel installed but if I try to install pyside using this command:
`nix-env -i python2.7-pyside`
I got a compiling error. I would expect all dependencies being downloaded and compiled.

The error looks like this:

```
1 warning generated.
4 warnings generated.
[  3%] Linking CXX shared library libpyside-python2.7.dylib
[  3%] Built target pyside
make: *** [Makefile:139: all] Error 2
builder for ‘/nix/store/8q7pafp19jzhaam07dj17rh5m5na12vc-python2.7-pyside-1.2.4.drv’ failed with exit code 2
error: build of ‘/nix/store/8q7pafp19jzhaam07dj17rh5m5na12vc-python2.7-pyside-1.2.4.drv’ failed

```
Nix looks awesome so far. Some help would be great, thanx in advance.

## Technical details

* System: osx sierra 10.12.4
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09pre107131.c882b967c1
* Sandboxing enabled:  /etc/nix/nix.conf: No such file or directory

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25619
