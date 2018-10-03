From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.11.4 -> 3.12.0
Date: Wed, 03 Oct 2018 20:45:18 +0000
Message-ID: <47804.c426795729@nixpkgs.nixlore.dev>
In-Reply-To: <47804@nixpkgs.nixlore.dev>
References: <47804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47804#issuecomment-426795729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47804&attempt_id=81168182-fd44-4304-b802-7879cd4bb394)

Attempted: facter

Partial log (click to expand)
```
In file included from /build/source/lib/inc/internal/detectors/ldom_detector.hpp:3:0,
                 from /build/source/lib/src/detectors/ldom_detector.cc:1:
/build/source/lib/inc/whereami/result.hpp:61:45: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
         T get(std::string const& key) const throw(boost::bad_get)
                                             ^~~~~
make[1]: *** [CMakeFiles/Makefile2:164: lib/CMakeFiles/libprojectsrc.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/8rg2jrm4sasdjy9zbcm4r6hhyzpjp8py-libwhereami-0.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/kbfwjb0309djmrrkws2d8ays9xr4v1mn-facter-3.12.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kbfwjb0309djmrrkws2d8ays9xr4v1mn-facter-3.12.0.drv' failed
```
