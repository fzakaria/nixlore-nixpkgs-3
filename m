From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cplus: 1.2.0 -> 2.0.0
Date: Fri, 13 Apr 2018 10:05:23 +0000
Message-ID: <38894.c381089275@nixpkgs.nixlore.dev>
In-Reply-To: <38894@nixpkgs.nixlore.dev>
References: <38894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38894#issuecomment-381089275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38894&attempt_id=cc1c6b65-b485-4d5e-a339-aeb2b897c9d0)

Attempted: log4cplus

Partial log (click to expand)
```
make[1]: Leaving directory '/build/log4cplus-2.0.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/21axsjmh9ibm4af44pch3xa1v2gbq6pi-log4cplus-2.0.0
shrinking /nix/store/21axsjmh9ibm4af44pch3xa1v2gbq6pi-log4cplus-2.0.0/lib/liblog4cplusU-2.0.so.3.1.2
shrinking /nix/store/21axsjmh9ibm4af44pch3xa1v2gbq6pi-log4cplus-2.0.0/lib/liblog4cplus-2.0.so.3.1.2
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/21axsjmh9ibm4af44pch3xa1v2gbq6pi-log4cplus-2.0.0/lib
patching script interpreter paths in /nix/store/21axsjmh9ibm4af44pch3xa1v2gbq6pi-log4cplus-2.0.0
checking for references to /build in /nix/store/21axsjmh9ibm4af44pch3xa1v2gbq6pi-log4cplus-2.0.0...
/nix/store/21axsjmh9ibm4af44pch3xa1v2gbq6pi-log4cplus-2.0.0
```
