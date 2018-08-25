From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 18.5.1 -> 18.10.3
Date: Sat, 25 Aug 2018 22:21:08 +0000
Message-ID: <45585.c416000235@nixpkgs.nixlore.dev>
In-Reply-To: <45585@nixpkgs.nixlore.dev>
References: <45585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45585#issuecomment-416000235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45585&attempt_id=4af9fc3b-d96e-4e30-b8c8-96dfeb39dca1)

Attempted: clickhouse

Partial log (click to expand)
```
../libcpuid/.libs/libcpuid.so: undefined reference to `exec_cpuid'
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:389: cpuid_tool] Error 1
make[2]: Leaving directory '/build/source/cpuid_tool'
make[1]: *** [Makefile:459: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:368: all] Error 2
builder for '/nix/store/x1c07idcqvh204g0hkwjk7rz3xfa7rhb-libcpuid-0.4.0.drv' failed with exit code 2
cannot build derivation '/nix/store/6gg8vk00r6df3xi7vj3dbrdv9vcxyxw8-clickhouse-18.10.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6gg8vk00r6df3xi7vj3dbrdv9vcxyxw8-clickhouse-18.10.3.drv' failed
```
