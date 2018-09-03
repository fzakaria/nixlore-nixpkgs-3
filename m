From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: init at 0.25.1
Date: Mon, 03 Sep 2018 23:26:54 +0000
Message-ID: <45963.c418204895@nixpkgs.nixlore.dev>
In-Reply-To: <45963@nixpkgs.nixlore.dev>
References: <45963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45963#issuecomment-418204895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45963&attempt_id=7089f326-c62a-4f1c-8362-5d13511f428d)

Attempted: uefitool

Partial log (click to expand)
```
Undefined symbols for architecture x86_64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile.uefitool:226: UEFITool.app/Contents/MacOS/UEFITool] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-UEFITool-0.25.1.drv-0/UEFITool-0.25.1'
make: *** [Makefile:44: sub-uefitool-pro-make_first] Error 2
builder for '/nix/store/dh5fhyxhaab2p5pbpp63nc8sv5d0d1a1-UEFITool-0.25.1.drv' failed with exit code 2
error: build of '/nix/store/dh5fhyxhaab2p5pbpp63nc8sv5d0d1a1-UEFITool-0.25.1.drv' failed
```
