From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump: pythonPackages.simanneal, fastjet, herwig
Date: Wed, 21 Nov 2018 20:33:50 +0000
Message-ID: <49573.c440800505@nixpkgs.nixlore.dev>
In-Reply-To: <49573@nixpkgs.nixlore.dev>
References: <49573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49573#issuecomment-440800505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49573&attempt_id=5dcdb9d5-201e-4ea3-bd4a-eb89583936ff)

Attempted: python2Packages.simanneal, python3Packages.simanneal, fastjet, herwig

Partial log (click to expand)
```
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
clooptools.cc: In function 'int {anonymous}::start_redirection(std::__cxx11::string)':
clooptools.cc:111:12: warning: ignoring return value of 'FILE* freopen(const char*, const char*, FILE*)', declared with attribute warn_unused_result [-Wunused-result]
     freopen(logfilename.c_str(), "a", stdout);
     ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: Leaving directory '/build/Herwig-7.1.4/Looptools'
make: *** [Makefile:520: all-recursive] Error 1
builder for '/nix/store/cxaxm0vql8jmays1nn1wpwap89986n74-herwig-7.1.4.drv' failed with exit code 2
error: build of '/nix/store/cxaxm0vql8jmays1nn1wpwap89986n74-herwig-7.1.4.drv' failed
```
