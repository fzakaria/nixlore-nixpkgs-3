From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.12.1 -> 3.13.4
Date: Sat, 23 Feb 2019 08:12:38 +0000
Message-ID: <56059.c466628003@nixpkgs.nixlore.dev>
In-Reply-To: <56059@nixpkgs.nixlore.dev>
References: <56059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56059#issuecomment-466628003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin stdenv [won't build now](https://hydra.nixos.org/build/89367893) :-/
```
[ 83%] Linking CXX executable ../bin/cmakexbuild
ld: framework not found CoreServices
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
```
@NixOS/darwin-maintainers: I hope it will be easy to fix, can you have a look?
