From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: mark as broken
Date: Mon, 05 Mar 2018 09:45:21 +0000
Message-ID: <36156.c370364020@nixpkgs.nixlore.dev>
In-Reply-To: <36156@nixpkgs.nixlore.dev>
References: <36156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36156#issuecomment-370364020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36156&attempt_id=974bf819-30b5-4cb0-a97b-41106a127d7d)

Partial log (click to expand)
```
      ^
/tmp/nix-build-cpp-ethereum-1.3.0.drv-0/source/libethash/internal.c:477:2: note: here
  case ETHASH_IO_MEMO_MISMATCH:
  ^~~~
cc1: all warnings being treated as errors
make[2]: *** [libethash/CMakeFiles/ethash.dir/build.make:87: libethash/CMakeFiles/ethash.dir/internal.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:306: libethash/CMakeFiles/ethash.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for ‘/nix/store/g3hpn366117sb1rhdzzpi1v8s0s227bs-cpp-ethereum-1.3.0.drv’ failed with exit code 2
error: build of ‘/nix/store/g3hpn366117sb1rhdzzpi1v8s0s227bs-cpp-ethereum-1.3.0.drv’ failed
```
