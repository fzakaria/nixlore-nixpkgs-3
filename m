From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clingo: fix URL
Date: Mon, 12 Mar 2018 17:06:44 +0000
Message-ID: <36871.c372386740@nixpkgs.nixlore.dev>
In-Reply-To: <36871@nixpkgs.nixlore.dev>
References: <36871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36871#issuecomment-372386740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36871&attempt_id=e4fd99ae-92d1-4b0f-8a92-c3ba6f54ab1b)

Attempted: clingo

Partial log (click to expand)
```
[ 92%] Building CXX object libpyclingo/CMakeFiles/libpyclingo.dir/pyclingo.cc.o
/tmp/nix-build-clingo-5.2.2.drv-0/source/libpyclingo/pyclingo.cc:32:10: fatal error: 'Python.h' file not found
#include <Python.h>
         ^~~~~~~~~~
1 error generated.
make[2]: *** [libpyclingo/CMakeFiles/libpyclingo.dir/build.make:63: libpyclingo/CMakeFiles/libpyclingo.dir/pyclingo.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:521: libpyclingo/CMakeFiles/libpyclingo.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/6ssnz1bjxh964l9s3z6d20fc9w2x335r-clingo-5.2.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/6ssnz1bjxh964l9s3z6d20fc9w2x335r-clingo-5.2.2.drv' failed
```
