From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asymptote runtime problem in "three" module
Date: Wed, 01 Nov 2017 22:30:59 +0000
Message-ID: <31097.c341262790@nixpkgs.nixlore.dev>
In-Reply-To: <31097@nixpkgs.nixlore.dev>
References: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097#issuecomment-341262790
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running NixOS with nvidia (unstable), getting
```
freeglut (./result/bin/asy):  ERROR:  Internal error <FBConfig with necessary capabilities not found> in function fgOpenWindow
```
but **no** swrast errors &ndash; those would hint at bad configuration of `LD_LIBRARY_PATH` or something similar.
