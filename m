From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen: replace with eigen3_3: 3.2.10 -> 3.3.5
Date: Mon, 19 Nov 2018 10:48:19 +0000
Message-ID: <50702.c439850696@nixpkgs.nixlore.dev>
In-Reply-To: <50702@nixpkgs.nixlore.dev>
References: <50702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50702#issuecomment-439850696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50702&attempt_id=20b6678c-0896-4184-81b9-4b44e489a677)

Attempted: eigen

Partial log (click to expand)
```
-- Installing: /nix/store/i1kjig5qdrpkb6hm2533g6xj3rg8v8kw-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/RunQueue.h
-- Installing: /nix/store/i1kjig5qdrpkb6hm2533g6xj3rg8v8kw-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/ThreadYield.h
-- Installing: /nix/store/i1kjig5qdrpkb6hm2533g6xj3rg8v8kw-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/ThreadPoolInterface.h
-- Installing: /nix/store/i1kjig5qdrpkb6hm2533g6xj3rg8v8kw-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/NonBlockingThreadPool.h
-- Installing: /nix/store/i1kjig5qdrpkb6hm2533g6xj3rg8v8kw-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/ThreadLocal.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i1kjig5qdrpkb6hm2533g6xj3rg8v8kw-eigen-3.3.5
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i1kjig5qdrpkb6hm2533g6xj3rg8v8kw-eigen-3.3.5
checking for references to /build/ in /nix/store/i1kjig5qdrpkb6hm2533g6xj3rg8v8kw-eigen-3.3.5...
```
