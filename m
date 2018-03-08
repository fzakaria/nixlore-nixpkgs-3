From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-xt: 0.11G2 -> 0.11H
Date: Thu, 08 Mar 2018 22:53:34 +0000
Message-ID: <36568.c371652930@nixpkgs.nixlore.dev>
In-Reply-To: <36568@nixpkgs.nixlore.dev>
References: <36568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36568#issuecomment-371652930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36568&attempt_id=7f79c494-9914-447a-8d9a-5bcaa74b4f9b)

Partial log (click to expand)
```
                 ^~~~~
  CXX      test/test_test_bitcoin-bloom_tests.o
In file included from ./txdb.h:10:0,
                 from ./test/test_bitcoin.h:7,
                 from test/bloom_tests.cpp:17:
./leveldbwrapper.h:25:49: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
 void HandleError(const leveldb::Status& status) throw(leveldb_error);
                                                 ^~~~~
building of '/nix/store/dcgprrn8dj3baqi2qzscws4qmah9h970-bitcoin-xt-0.11H.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/dcgprrn8dj3baqi2qzscws4qmah9h970-bitcoin-xt-0.11H.drv' failed
```
