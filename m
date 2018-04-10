From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openclonk 8.1
Date: Tue, 10 Apr 2018 08:01:55 +0000
Message-ID: <37908.c380010789@nixpkgs.nixlore.dev>
In-Reply-To: <37908@nixpkgs.nixlore.dev>
References: <37908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37908#issuecomment-380010789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37908&attempt_id=8e9eb5c2-b564-4747-9afa-b507ab14bbc8)

Attempted: openclonk

Partial log (click to expand)
```
/build/openclonk-release-8.1-src/src/lib/C4InputValidation.cpp:62:3: note: here
   case VAL_FullPath:        // full filename paths
   ^~~~
[ 12%] Linking CXX static library liblibmisc.a
[ 12%] Built target libmisc
[ 12%] Linking CXX static library liblibopenclonk.a
[ 12%] Built target libopenclonk
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/cyjpx32kc2sxn4yv4k1y7i12lawy000n-openclonk-8.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/cyjpx32kc2sxn4yv4k1y7i12lawy000n-openclonk-8.1.drv' failed
```
