From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Tue, 21 Aug 2018 04:26:31 +0000
Message-ID: <43754.c414545952@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-414545952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=23e826f7-4cf3-4177-a407-081d9636b0e3)

Attempted: photivo

Partial log (click to expand)
```
                                                ^~~~~~
In file included from /build/hg-archive/Sources/ptLensfun.h:29:0,
                 from /build/hg-archive/Sources/ptLensfun.cpp:24:
/nix/store/p4q0wi3lb03cankslrhgkswnmr9j6i9j-lensfun-0.3.95/include/lensfun/lensfun.h:1061:23: note: declared here
     DEPRECATED char **Mounts;
                       ^~~~~~
make[1]: *** [CMakeFiles/Makefile2:105: CMakeFiles/photivo.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/h8bdjh57f5b2g3jv2lbccid32lhyp0f0-photivo-2014-01-25.drv' failed with exit code 2
error: build of '/nix/store/h8bdjh57f5b2g3jv2lbccid32lhyp0f0-photivo-2014-01-25.drv' failed
```
