From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.10.0 -> 0.11.0
Date: Wed, 10 Oct 2018 17:56:54 +0000
Message-ID: <48066.c428669654@nixpkgs.nixlore.dev>
In-Reply-To: <48066@nixpkgs.nixlore.dev>
References: <48066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48066#issuecomment-428669654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48066&attempt_id=6a2fbb18-f617-4020-a4c1-cc14bf9d0844)

Attempted: arrow-cpp

Partial log (click to expand)
```
57: /build/apache-arrow-0.11.0/cpp/build/src/parquet/util
56/56 Test #57: parquet-memory-test ................   Passed    0.06 sec

100% tests passed, 0 tests failed out of 56

Label Time Summary:
parquet     =  15.67 sec*proc (18 tests)
unittest    = 111.05 sec*proc (56 tests)

Total Test time (real) = 111.08 sec
```
