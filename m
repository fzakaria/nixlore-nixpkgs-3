From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: disable zstd
Date: Mon, 22 Oct 2018 20:51:00 +0000
Message-ID: <48833.c431980468@nixpkgs.nixlore.dev>
In-Reply-To: <48833@nixpkgs.nixlore.dev>
References: <48833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48833#issuecomment-431980468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48833&attempt_id=691f5696-8864-4da3-8c2f-f36eac5bd0c3)

Attempted: arrow-cpp

Partial log (click to expand)
```
  See also

    /build/apache-arrow-0.11.0/cpp/build/zstd_ep-prefix/src/zstd_ep-stamp/zstd_ep-download-*.log


make[2]: *** [CMakeFiles/zstd_ep.dir/build.make:90: zstd_ep-prefix/src/zstd_ep-stamp/zstd_ep-download] Error 1
make[1]: *** [CMakeFiles/Makefile2:449: CMakeFiles/zstd_ep.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/95f4466vbpxr4gv0p0pc8kkzxkj6qd2m-arrow-cpp-0.11.0.drv' failed with exit code 2
error: build of '/nix/store/95f4466vbpxr4gv0p0pc8kkzxkj6qd2m-arrow-cpp-0.11.0.drv' failed
```
