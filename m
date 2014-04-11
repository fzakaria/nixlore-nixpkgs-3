From: "fmap" <fmap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GCC: option to build ObjC compiler
Date: Fri, 11 Apr 2014 03:51:06 +0000
Message-ID: <2204.c40168555@nixpkgs.nixlore.dev>
In-Reply-To: <2204@nixpkgs.nixlore.dev>
References: <2204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2204#issuecomment-40168555
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds okay, but I'm not getting a compiler out of it.

```
$ gcc -###
Using built-in specs.
COLLECT_GCC=/nix/store/s90npb1zpsjrmihb14dhikn9whw5zyyd-gcc-4.8.2/bin/gcc
COLLECT_LTO_WRAPPER=/nix/store/s90npb1zpsjrmihb14dhikn9whw5zyyd-gcc-4.8.2/libexec/gcc/x86_64-unknown-linux-gnu/4.8.2/lto-wrapper
Target: x86_64-unknown-linux-gnu
Configured with: 
Thread model: posix
gcc version 4.8.2 (GCC) 
$ gcc -c -o Main_objc.o Main_objc.m
gcc: error: Main_objc.m: Objective-C compiler not installed on this system
```
