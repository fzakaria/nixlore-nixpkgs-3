From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.10.0 -> 0.11.0
Date: Wed, 10 Oct 2018 17:52:11 +0000
Message-ID: <48066.c428668000@nixpkgs.nixlore.dev>
In-Reply-To: <48066@nixpkgs.nixlore.dev>
References: <48066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48066#issuecomment-428668000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48066&attempt_id=7bbb4ebe-5dff-4a9f-b308-14054ec846e0)

Attempted: arrow-cpp

Partial log (click to expand)
```
57: /build/apache-arrow-0.11.0/cpp/build/src/parquet/util
56/56 Test #57: parquet-memory-test ................   Passed    0.08 sec

100% tests passed, 0 tests failed out of 56

Label Time Summary:
parquet     =  13.99 sec*proc (18 tests)
unittest    = 111.41 sec*proc (56 tests)

Total Test time (real) = 111.85 sec
```
