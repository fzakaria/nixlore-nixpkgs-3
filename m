From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.11.2 -> 3.11.3
Date: Sun, 22 Jul 2018 02:36:29 +0000
Message-ID: <43944.c406836780@nixpkgs.nixlore.dev>
In-Reply-To: <43944@nixpkgs.nixlore.dev>
References: <43944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43944#issuecomment-406836780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43944&attempt_id=34b0116f-f408-436e-ba27-771958243c19)

Attempted: facter

Partial log (click to expand)
```
In file included from /build/source/lib/inc/internal/detectors/nspawn_detector.hpp:3:0,
                 from /build/source/lib/src/detectors/nspawn_detector.cc:1:
/build/source/lib/inc/whereami/result.hpp:61:45: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
         T get(std::string const& key) const throw(boost::bad_get)
                                             ^~~~~
make[1]: *** [CMakeFiles/Makefile2:159: lib/CMakeFiles/libprojectsrc.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/sa412qhvm49rfqxapdvgr58az6c46vnb-libwhereami-0.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/0dsjkhnx7jahdw9qx58mxs3i27mallpw-facter-3.11.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0dsjkhnx7jahdw9qx58mxs3i27mallpw-facter-3.11.3.drv' failed
```
