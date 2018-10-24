From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix for zstd 1.3.6+
Date: Wed, 24 Oct 2018 00:15:33 +0000
Message-ID: <48928.c432466632@nixpkgs.nixlore.dev>
In-Reply-To: <48928@nixpkgs.nixlore.dev>
References: <48928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48928#issuecomment-432466632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48928&attempt_id=e11d3ad4-e005-48a3-bee5-a520e7ce86a0)

Attempted: arrow-cpp

Partial log (click to expand)
```
57: /private/tmp/nix-build-arrow-cpp-0.11.0.drv-0/apache-arrow-0.11.0/cpp/build/src/parquet/util
56/56 Test #57: parquet-memory-test ................   Passed    0.14 sec

100% tests passed, 0 tests failed out of 56

Label Time Summary:
parquet     = 111.44 sec*proc (18 tests)
unittest    = 884.66 sec*proc (56 tests)

Total Test time (real) = 899.70 sec
```
