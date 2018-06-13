From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catch: add separate derivation for the catch2 branch
Date: Wed, 13 Jun 2018 17:39:19 +0000
Message-ID: <41488.c397023573@nixpkgs.nixlore.dev>
In-Reply-To: <41488@nixpkgs.nixlore.dev>
References: <41488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41488#issuecomment-397023573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41488&attempt_id=50cb720f-2fb1-42d6-bebb-d4bcad9f6d49)

Attempted: catch, cpp-gsl, libjson-rpc-cpp

Partial log (click to expand)
```
shrinking /nix/store/8kqpzlpyzzknnbkckwwqm4n7ky6ial2f-libjson-rpc-cpp-0.7.0/lib/libjsonrpccpp-common.so.0.7.0
shrinking /nix/store/8kqpzlpyzzknnbkckwwqm4n7ky6ial2f-libjson-rpc-cpp-0.7.0/lib/libjsonrpccpp-server.so.0.7.0
gzipping man pages under /nix/store/8kqpzlpyzzknnbkckwwqm4n7ky6ial2f-libjson-rpc-cpp-0.7.0/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8kqpzlpyzzknnbkckwwqm4n7ky6ial2f-libjson-rpc-cpp-0.7.0/lib  /nix/store/8kqpzlpyzzknnbkckwwqm4n7ky6ial2f-libjson-rpc-cpp-0.7.0/bin
patching script interpreter paths in /nix/store/8kqpzlpyzzknnbkckwwqm4n7ky6ial2f-libjson-rpc-cpp-0.7.0
/nix/store/pl6izm18158ami9i4qxr2hrap224qfml-catch-2.2.3
checking for references to /build in /nix/store/8kqpzlpyzzknnbkckwwqm4n7ky6ial2f-libjson-rpc-cpp-0.7.0...
/nix/store/dky3nrbgqgkg80wwibwry1g7hp95f256-GSL-unstable-2017-02-15
/nix/store/8kqpzlpyzzknnbkckwwqm4n7ky6ial2f-libjson-rpc-cpp-0.7.0
```
