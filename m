From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Tue, 28 Aug 2018 16:28:50 +0000
Message-ID: <45432.c416652390@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416652390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=4d69fe80-986a-487c-bcde-cf0469a922bc)

Attempted: texlive.bin.xindy, biber

Partial log (click to expand)
```
../src/spvw_sigsegv.d:79:10: warning: this statement may fall through [-Wimplicit-fallthrough=]
       if (serious)
          ^
../src/spvw_sigsegv.d:82:5: note: here
     default:
     ^~~~~~~
make: *** [Makefile:1374: spvw.o] Error 1
builder for '/nix/store/zqpx3h01zfnfpap8yy2hg90v78wvcd0a-clisp-2.49.drv' failed with exit code 2
cannot build derivation '/nix/store/4balhsbkyris7jhmawz42bps12346bml-texlive-xindy.bin-2018.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4balhsbkyris7jhmawz42bps12346bml-texlive-xindy.bin-2018.drv' failed
```
