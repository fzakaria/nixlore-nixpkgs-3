From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.05.28.00 -> 2018.06.11.00
Date: Thu, 14 Jun 2018 14:45:52 +0000
Message-ID: <42014.c397321915@nixpkgs.nixlore.dev>
In-Reply-To: <42014@nixpkgs.nixlore.dev>
References: <42014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42014#issuecomment-397321915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42014&attempt_id=fa7de72e-698d-4a0b-b61b-9a44f34db582)

Attempted: folly

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3x7mc1n99r135i68xrax71bqcxpk6cbs-folly-2018.06.11.00
shrinking /nix/store/3x7mc1n99r135i68xrax71bqcxpk6cbs-folly-2018.06.11.00/lib/libfolly.so.57.0.0
shrinking /nix/store/3x7mc1n99r135i68xrax71bqcxpk6cbs-folly-2018.06.11.00/lib/libfollyinit.so.57.0.0
shrinking /nix/store/3x7mc1n99r135i68xrax71bqcxpk6cbs-folly-2018.06.11.00/lib/libfollylogging.so.57.0.0
shrinking /nix/store/3x7mc1n99r135i68xrax71bqcxpk6cbs-folly-2018.06.11.00/lib/libfollybenchmark.so.57.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3x7mc1n99r135i68xrax71bqcxpk6cbs-folly-2018.06.11.00/lib
patching script interpreter paths in /nix/store/3x7mc1n99r135i68xrax71bqcxpk6cbs-folly-2018.06.11.00
checking for references to /build in /nix/store/3x7mc1n99r135i68xrax71bqcxpk6cbs-folly-2018.06.11.00...
/nix/store/3x7mc1n99r135i68xrax71bqcxpk6cbs-folly-2018.06.11.00
```
