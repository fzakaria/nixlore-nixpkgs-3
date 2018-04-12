From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eq10q: fix build with glibc 2.27
Date: Thu, 12 Apr 2018 15:47:08 +0000
Message-ID: <38855.c380852398@nixpkgs.nixlore.dev>
In-Reply-To: <38855@nixpkgs.nixlore.dev>
References: <38855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38855#issuecomment-380852398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38855&attempt_id=8c65b36c-dd07-4702-8cdc-f90d142b156e)

Attempted: eq10q

Partial log (click to expand)
```
[ 41%] Built target bassupwin
[ 43%] Linking CXX static library ../../../bin/libmidsidewin.a
[ 43%] Built target midsidewin
[ 44%] Linking CXX static library ../../../bin/libdynamicwin.a
[ 44%] Built target dynamicwin
[ 45%] Linking CXX static library ../../../bin/libeqwin.a
[ 45%] Built target eqwin
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/asgnvs5i6f4zs88qdbqclg6fy2fdn47p-eq10q-2.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/asgnvs5i6f4zs88qdbqclg6fy2fdn47p-eq10q-2.2.drv' failed
```
