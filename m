From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.11.1 -> 3.11.2
Date: Tue, 19 Jun 2018 20:57:07 +0000
Message-ID: <42273.c398543100@nixpkgs.nixlore.dev>
In-Reply-To: <42273@nixpkgs.nixlore.dev>
References: <42273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42273#issuecomment-398543100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42273&attempt_id=720793b6-dfff-41e5-a963-cd642ce785bb)

Attempted: facter

Partial log (click to expand)
```
In file included from /build/source/lib/inc/internal/detectors/xen_detector.hpp:3:0,
                 from /build/source/lib/src/detectors/xen_detector.cc:2:
/build/source/lib/inc/whereami/result.hpp:61:45: warning: dynamic exception specifications are deprecated in C++11 [-Wdeprecated]
         T get(std::string const& key) const throw(boost::bad_get)
                                             ^~~~~
make[1]: *** [CMakeFiles/Makefile2:159: lib/CMakeFiles/libprojectsrc.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/4jdkppqk4qqjhf4vls1pjlcp57qz3xgk-libwhereami-0.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/40r1l23ha7dvpvq8zp47m4b9fclndma3-facter-3.11.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/40r1l23ha7dvpvq8zp47m4b9fclndma3-facter-3.11.2.drv' failed
```
