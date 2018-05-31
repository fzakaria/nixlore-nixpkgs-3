From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herwig 7.1.3
Date: Thu, 31 May 2018 00:43:29 +0000
Message-ID: <41283.c393364725@nixpkgs.nixlore.dev>
In-Reply-To: <41283@nixpkgs.nixlore.dev>
References: <41283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41283#issuecomment-393364725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41283&attempt_id=8603646d-174a-46de-ae96-8f16a63a3166)

Attempted: herwig, thepeg

Partial log (click to expand)
```
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [Makefile:1045: D/libHwLooptoolsXFC_la-D0func.lo] Error 1
clooptools.cc: In function 'int {anonymous}::start_redirection(std::__cxx11::string)':
clooptools.cc:111:12: warning: ignoring return value of 'FILE* freopen(const char*, const char*, FILE*)', declared with attribute warn_unused_result [-Wunused-result]
     freopen(logfilename.c_str(), "a", stdout);
     ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: Leaving directory '/build/Herwig-7.1.3/Looptools'
make: *** [Makefile:520: all-recursive] Error 1
builder for '/nix/store/b9n5kwx3im19czhrsp3avykd13qqgl9x-herwig-7.1.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/b9n5kwx3im19czhrsp3avykd13qqgl9x-herwig-7.1.3.drv' failed
```
