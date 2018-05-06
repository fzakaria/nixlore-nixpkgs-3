From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: init at 0.16.0.4
Date: Sun, 06 May 2018 15:17:57 +0000
Message-ID: <39999.c386886941@nixpkgs.nixlore.dev>
In-Reply-To: <39999@nixpkgs.nixlore.dev>
References: <39999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39999#issuecomment-386886941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39999&attempt_id=cc6c509a-840a-4dfa-95ae-ee50568ccf57)

Attempted: particl-core

Partial log (click to expand)
```
  CXX      test/test_particl-random_tests.o
  CXX      test/test_particl-reverselock_tests.o
  CXX      test/test_particl-rpc_tests.o
  CXX      test/test_particl-sanity_tests.o
  CXX      test/test_particl-scheduler_tests.o
  CXX      test/test_particl-script_P2SH_tests.o
  CXX      test/test_particl-script_P2PKH_tests.o
  CXX      test/test_particl-script_tests.o
building of '/nix/store/513yzx35xi6zl6pcvbrayn7k13kwbvmr-particl-core-0.16.0.4.drv' timed out after 3600 seconds
error: build of '/nix/store/513yzx35xi6zl6pcvbrayn7k13kwbvmr-particl-core-0.16.0.4.drv' failed
```
