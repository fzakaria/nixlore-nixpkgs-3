From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.10.0 -> 0.11.0
Date: Tue, 09 Oct 2018 20:54:46 +0000
Message-ID: <48066.c428348152@nixpkgs.nixlore.dev>
In-Reply-To: <48066@nixpkgs.nixlore.dev>
References: <48066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48066#issuecomment-428348152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48066&attempt_id=9db50d0a-af1f-4022-bc2f-a2a96543f5d5)

Attempted: arrow-cpp

Partial log (click to expand)
```
57: /private/tmp/nix-build-arrow-cpp-0.11.0.drv-0/apache-arrow-0.11.0/cpp/build/src/parquet/util
56/56 Test #57: parquet-memory-test ................   Passed    0.15 sec

100% tests passed, 0 tests failed out of 56

Label Time Summary:
parquet     =  16.75 sec*proc (18 tests)
unittest    = 119.49 sec*proc (56 tests)

Total Test time (real) = 119.57 sec
```
