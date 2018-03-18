From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Sun, 18 Mar 2018 21:56:53 +0000
Message-ID: <37141.c374053824@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-374053824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37141&attempt_id=8e994f34-1cf8-4291-baf0-9fd0b9bcfb7d)

Attempted: pythonPackages.tkinter

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/df1a7v3pllwimlnb3inqbnhk7ycanzaw-python2.7-tkinter-2.7.14/lib
patching script interpreter paths in /nix/store/df1a7v3pllwimlnb3inqbnhk7ycanzaw-python2.7-tkinter-2.7.14
/nix/store/df1a7v3pllwimlnb3inqbnhk7ycanzaw-python2.7-tkinter-2.7.14
```
