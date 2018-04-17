From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: 1.12.0 -> 1.12.1
Date: Tue, 17 Apr 2018 13:50:27 +0000
Message-ID: <39071.c381999597@nixpkgs.nixlore.dev>
In-Reply-To: <39071@nixpkgs.nixlore.dev>
References: <39071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39071#issuecomment-381999597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39071&attempt_id=f2ba7050-1460-411b-9a92-bb3b999a395a)

Attempted: asio

Partial log (click to expand)
```
      pinger::handle_receive(unsigned long) in ping.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:1274: icmp/ping] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-asio-1.12.1.drv-0/asio-1.12.1/src/examples/cpp03'
make[1]: *** [Makefile:335: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-asio-1.12.1.drv-0/asio-1.12.1/src'
make: *** [Makefile:366: all-recursive] Error 1
builder for '/nix/store/m59z4xb2l86x10lw49d8i2i7zwqhghah-asio-1.12.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/m59z4xb2l86x10lw49d8i2i7zwqhghah-asio-1.12.1.drv' failed
```
