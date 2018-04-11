From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fox_1_6: 1.6.56 -> 1.6.57
Date: Wed, 11 Apr 2018 07:08:33 +0000
Message-ID: <38730.c380350130@nixpkgs.nixlore.dev>
In-Reply-To: <38730@nixpkgs.nixlore.dev>
References: <38730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38730#issuecomment-380350130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38730&attempt_id=79734ba1-6ec0-4ac8-a165-fdb2bf77da32)

Attempted: fox_1_6

Partial log (click to expand)
```
  "_MPWaitOnSemaphore", referenced from:
      FX::FXSemaphore::wait() in FXThread.o
      FX::FXSemaphore::trywait() in FXThread.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:959: libFOX-1.6.la] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-fox-1.6.57.drv-0/fox-1.6.57/src'
make: *** [Makefile:495: all-recursive] Error 1
builder for '/nix/store/vldh5p03k2hj7w2i81nnk18js7aljb5f-fox-1.6.57.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/vldh5p03k2hj7w2i81nnk18js7aljb5f-fox-1.6.57.drv' failed
```
