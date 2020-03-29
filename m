From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost17x: 1.7.1 -> 1.7.2
Date: Sun, 29 Mar 2020 02:16:03 +0000
Message-ID: <83419.r383366283@nixpkgs.nixlore.dev>
In-Reply-To: <83419@nixpkgs.nixlore.dev>
References: <83419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83419#pullrequestreview-383366283
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like at least `rippled` has issues:

```
                 from /build/source/src/ripple/unity/soci_ripple.cpp:21:
include/boost/coroutine/asymmetric_coroutine.hpp:2388:1: note:   'boost::coroutines::end'
make[2]: *** [CMakeFiles/rippled.dir/build.make:375: CMakeFiles/rippled.dir/src/ripple/unity/soci_ripple.cpp.o] Error 1
```
Mind taking a look and running `nixpkgs-review` to see if there are others?
