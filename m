From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.11.3 -> 3.11.4
Date: Fri, 31 Aug 2018 02:21:27 +0000
Message-ID: <45836.c417529698@nixpkgs.nixlore.dev>
In-Reply-To: <45836@nixpkgs.nixlore.dev>
References: <45836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45836#issuecomment-417529698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45836&attempt_id=5f8d07cc-287a-4378-b3a5-00946f01053b)

Attempted: facter

Partial log (click to expand)
```
In file included from /build/source/lib/inc/internal/detectors/ldom_detector.hpp:3:0,
                 from /build/source/lib/src/detectors/ldom_detector.cc:1:
/build/source/lib/inc/whereami/result.hpp:61:45: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
         T get(std::string const& key) const throw(boost::bad_get)
                                             ^~~~~
make[1]: *** [CMakeFiles/Makefile2:159: lib/CMakeFiles/libprojectsrc.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/azwcgxasw012i0dy3cv26rmrffydczyf-libwhereami-0.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/9rkq8vnlhr3526k19wq305ykd9inb4p1-facter-3.11.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9rkq8vnlhr3526k19wq305ykd9inb4p1-facter-3.11.4.drv' failed
```
