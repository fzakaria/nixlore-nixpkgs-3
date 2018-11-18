From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen3_3: fix EIGEN3_INCLUDE_DIR location
Date: Sun, 18 Nov 2018 21:28:09 +0000
Message-ID: <50628.c439727311@nixpkgs.nixlore.dev>
In-Reply-To: <50628@nixpkgs.nixlore.dev>
References: <50628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50628#issuecomment-439727311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50628&attempt_id=37fcf0af-c4d8-4997-b4cf-2fe6ad599c61)

Attempted: eigen3_3

Partial log (click to expand)
```
-- Installing: /nix/store/iv6sglpzciv7sv4lvy3jcvf1y25lniga-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/RunQueue.h
-- Installing: /nix/store/iv6sglpzciv7sv4lvy3jcvf1y25lniga-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/ThreadYield.h
-- Installing: /nix/store/iv6sglpzciv7sv4lvy3jcvf1y25lniga-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/ThreadPoolInterface.h
-- Installing: /nix/store/iv6sglpzciv7sv4lvy3jcvf1y25lniga-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/NonBlockingThreadPool.h
-- Installing: /nix/store/iv6sglpzciv7sv4lvy3jcvf1y25lniga-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/ThreadLocal.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iv6sglpzciv7sv4lvy3jcvf1y25lniga-eigen-3.3.5
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/iv6sglpzciv7sv4lvy3jcvf1y25lniga-eigen-3.3.5
checking for references to /build in /nix/store/iv6sglpzciv7sv4lvy3jcvf1y25lniga-eigen-3.3.5...
```
