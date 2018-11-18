From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen3_3: fix EIGEN3_INCLUDE_DIR location
Date: Sun, 18 Nov 2018 21:28:05 +0000
Message-ID: <50628.c439727306@nixpkgs.nixlore.dev>
In-Reply-To: <50628@nixpkgs.nixlore.dev>
References: <50628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50628#issuecomment-439727306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50628&attempt_id=d8075f69-0631-40b5-b0b6-40aed426c98e)

Attempted: eigen3_3

Partial log (click to expand)
```
-- Installing: /nix/store/bqlfvh78c1l835fglka6l9m9d8cs3j08-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/ThreadYield.h
-- Installing: /nix/store/bqlfvh78c1l835fglka6l9m9d8cs3j08-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/util
-- Installing: /nix/store/bqlfvh78c1l835fglka6l9m9d8cs3j08-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/util/CXX11Meta.h
-- Installing: /nix/store/bqlfvh78c1l835fglka6l9m9d8cs3j08-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/util/CXX11Workarounds.h
-- Installing: /nix/store/bqlfvh78c1l835fglka6l9m9d8cs3j08-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/util/EmulateArray.h
-- Installing: /nix/store/bqlfvh78c1l835fglka6l9m9d8cs3j08-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/util/EmulateCXX11Meta.h
-- Installing: /nix/store/bqlfvh78c1l835fglka6l9m9d8cs3j08-eigen-3.3.5/include/eigen3/unsupported/Eigen/CXX11/src/util/MaxSizeVector.h
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bqlfvh78c1l835fglka6l9m9d8cs3j08-eigen-3.3.5
```
