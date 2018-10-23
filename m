From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix for zstd 1.3.6+
Date: Tue, 23 Oct 2018 23:56:26 +0000
Message-ID: <48928.c432463058@nixpkgs.nixlore.dev>
In-Reply-To: <48928@nixpkgs.nixlore.dev>
References: <48928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48928#issuecomment-432463058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48928&attempt_id=3b3dd3b3-c6f8-4d06-a7d9-e3ca5906ebb0)

Attempted: arrow-cpp

Partial log (click to expand)
```
57: /build/apache-arrow-0.11.0/cpp/build/src/parquet/util
56/56 Test #57: parquet-memory-test ................   Passed    0.05 sec

100% tests passed, 0 tests failed out of 56

Label Time Summary:
parquet     =  14.70 sec*proc (18 tests)
unittest    = 110.12 sec*proc (56 tests)

Total Test time (real) = 110.15 sec
```
