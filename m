From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen: 3.3.3 -> 3.3.4
Date: Sun, 18 Mar 2018 08:04:47 +0000
Message-ID: <37279.c373979882@nixpkgs.nixlore.dev>
In-Reply-To: <37279@nixpkgs.nixlore.dev>
References: <37279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37279#issuecomment-373979882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37279&attempt_id=d510ca6c-a0c7-4de4-a704-4c0aabd69ec5)

Attempted: eigen3_3

Partial log (click to expand)
```
-- Installing: /nix/store/q5xnlq781hvj0skjlhnb1qw1k69pf048-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/RunQueue.h
-- Installing: /nix/store/q5xnlq781hvj0skjlhnb1qw1k69pf048-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/ThreadYield.h
-- Installing: /nix/store/q5xnlq781hvj0skjlhnb1qw1k69pf048-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/ThreadPoolInterface.h
-- Installing: /nix/store/q5xnlq781hvj0skjlhnb1qw1k69pf048-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/NonBlockingThreadPool.h
-- Installing: /nix/store/q5xnlq781hvj0skjlhnb1qw1k69pf048-eigen-3.3.4/include/eigen3/unsupported/Eigen/CXX11/src/ThreadPool/ThreadLocal.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q5xnlq781hvj0skjlhnb1qw1k69pf048-eigen-3.3.4
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/q5xnlq781hvj0skjlhnb1qw1k69pf048-eigen-3.3.4
checking for references to /tmp/nix-build-eigen-3.3.4.drv-0 in /nix/store/q5xnlq781hvj0skjlhnb1qw1k69pf048-eigen-3.3.4...
```
