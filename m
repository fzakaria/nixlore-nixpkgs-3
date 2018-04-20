From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.11.0 -> 3.11.1
Date: Fri, 20 Apr 2018 14:03:11 +0000
Message-ID: <39247.c383106117@nixpkgs.nixlore.dev>
In-Reply-To: <39247@nixpkgs.nixlore.dev>
References: <39247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39247#issuecomment-383106117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39247&attempt_id=cad9de6a-74fa-42f2-b36e-bbaf43428b76)

Attempted: facter

Partial log (click to expand)
```
In file included from /build/source/lib/inc/internal/detectors/zone_detector.hpp:3:0,
                 from /build/source/lib/src/detectors/zone_detector.cc:1:
/build/source/lib/inc/whereami/result.hpp:61:45: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
         T get(std::string const& key) const throw(boost::bad_get)
                                             ^~~~~
make[1]: *** [CMakeFiles/Makefile2:159: lib/CMakeFiles/libprojectsrc.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/vagr81jgqhiqb7kr7h9krszyq6rzylh0-libwhereami-0.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/nib3dnrn8flji4r255jnrig6kdl336a8-facter-3.11.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/nib3dnrn8flji4r255jnrig6kdl336a8-facter-3.11.1.drv' failed
```
