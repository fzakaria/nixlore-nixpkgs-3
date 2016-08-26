From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Fri, 26 Aug 2016 15:51:11 +0000
Message-ID: <17902.c242773765@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-242773765
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in the libpython-regard:

```
checking for python version... (cached) 3.5
checking for python platform... (cached) darwin
checking for python script directory... (cached) ${prefix}/lib/python3.5/site-packages
checking for python extension module directory... (cached) ${exec_prefix}/lib/python3.5/site-packages
checking for headers required to compile python extensions... found
checking for libraries required to embed python... no
configure: error: Python libs not found. Windows and Darwin require Python modules to be explicitly linked to libpython.
builder for ‘/nix/store/9x99c31cvc2j3ql83rl9pgscj5ihrk0g-pygobject-3.20.0.drv’ failed with exit code 1
```
