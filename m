From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asymptote runtime problem in "three" module
Date: Wed, 01 Nov 2017 22:59:33 +0000
Message-ID: <31097.c341268254@nixpkgs.nixlore.dev>
In-Reply-To: <31097@nixpkgs.nixlore.dev>
References: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097#issuecomment-341268254
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
I gave a try to `echo $LD_LIBRARY_PATH`, got this:

    /run/opengl-driver/lib

The contents of the above directory: [opengl-driver-lib.txt](https://github.com/NixOS/nixpkgs/files/1435961/opengl-driver-lib.txt)

By the way, I didn't find `swrast_dri.so` in it. May be this is a cause of the problem?
