From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: disable zstd
Date: Mon, 22 Oct 2018 21:06:13 +0000
Message-ID: <48833.c431986295@nixpkgs.nixlore.dev>
In-Reply-To: <48833@nixpkgs.nixlore.dev>
References: <48833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48833#issuecomment-431986295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48833&attempt_id=adbd9656-3b2c-44d5-ac8d-909f81352425)

Attempted: arrow-cpp

Partial log (click to expand)
```
  See also

    /build/apache-arrow-0.11.0/cpp/build/zstd_ep-prefix/src/zstd_ep-stamp/zstd_ep-download-*.log


make[2]: *** [CMakeFiles/zstd_ep.dir/build.make:90: zstd_ep-prefix/src/zstd_ep-stamp/zstd_ep-download] Error 1
make[1]: *** [CMakeFiles/Makefile2:449: CMakeFiles/zstd_ep.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/9gaafv5k8f4ji2f0s91sa2sz5hxhv9v9-arrow-cpp-0.11.0.drv' failed with exit code 2
error: build of '/nix/store/9gaafv5k8f4ji2f0s91sa2sz5hxhv9v9-arrow-cpp-0.11.0.drv' failed
```
