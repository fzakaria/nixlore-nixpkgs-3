From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecell-solver: 4.8.0 -> 4.16.0
Date: Tue, 27 Feb 2018 03:06:34 +0000
Message-ID: <35711.c368731717@nixpkgs.nixlore.dev>
In-Reply-To: <35711@nixpkgs.nixlore.dev>
References: <35711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35711#issuecomment-368731717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35711&attempt_id=0bf5152d-5dd5-458f-ada1-6eb3afb2b5ac)

Partial log (click to expand)
```
[ 78%] Built target card-test-render.t.exe
[ 79%] Linking C executable card-test-parse.t.exe
[ 79%] Built target card-test-parse.t.exe
[ 80%] Linking C shared library libfreecell-solver.so
[ 81%] Linking C static library libfreecell-solver.a
[ 81%] Built target freecell-solver-static
[ 81%] Built target freecell-solver
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/fkv87inl64fp1dvvsb07b4bsnwqmv64y-freecell-solver-4.16.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/fkv87inl64fp1dvvsb07b4bsnwqmv64y-freecell-solver-4.16.0.drv' failed
```
