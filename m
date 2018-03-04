From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.24 -> 2.25
Date: Sun, 04 Mar 2018 14:39:18 +0000
Message-ID: <36295.c370234174@nixpkgs.nixlore.dev>
In-Reply-To: <36295@nixpkgs.nixlore.dev>
References: <36295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36295#issuecomment-370234174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36295&attempt_id=fc432e57-ca0f-4502-9784-dcba2b664d89)

Partial log (click to expand)
```
      _feh_cmp_filename in filelist.o
      _feh_cmp_name in filelist.o
      _feh_cmp_dirname in filelist.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:44: feh] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-feh-2.25.drv-0/feh-2.25/src'
make: *** [Makefile:6: build-src] Error 2
builder for '/nix/store/dpsmkhkd7021kc0jzyqcqijq3zd9by57-feh-2.25.drv' failed with exit code 2
error: build of '/nix/store/dpsmkhkd7021kc0jzyqcqijq3zd9by57-feh-2.25.drv' failed
```
