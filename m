From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial: cleanups
Date: Mon, 16 Jul 2018 19:52:43 +0000
Message-ID: <43623.c405361183@nixpkgs.nixlore.dev>
In-Reply-To: <43623@nixpkgs.nixlore.dev>
References: <43623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43623#issuecomment-405361183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43623&attempt_id=6ca642a2-e96b-43d9-a599-215e80266f25)

Attempted: clp, libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/i980j5h7sqkwcdqxi1njxp3f1cn7si37-clp-1.16.11/lib/libClp.so.1.13.11
shrinking /nix/store/i980j5h7sqkwcdqxi1njxp3f1cn7si37-clp-1.16.11/lib/libOsiCommonTests.so.1.12.9
shrinking /nix/store/i980j5h7sqkwcdqxi1njxp3f1cn7si37-clp-1.16.11/lib/libOsi.so.1.12.9
shrinking /nix/store/i980j5h7sqkwcdqxi1njxp3f1cn7si37-clp-1.16.11/lib/libCoinUtils.so.3.10.14
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i980j5h7sqkwcdqxi1njxp3f1cn7si37-clp-1.16.11/lib  /nix/store/i980j5h7sqkwcdqxi1njxp3f1cn7si37-clp-1.16.11/bin
patching script interpreter paths in /nix/store/i980j5h7sqkwcdqxi1njxp3f1cn7si37-clp-1.16.11
checking for references to /build in /nix/store/i980j5h7sqkwcdqxi1njxp3f1cn7si37-clp-1.16.11...
/nix/store/i980j5h7sqkwcdqxi1njxp3f1cn7si37-clp-1.16.11
/nix/store/yyv8v1cbb650agcxv5l94537qpj3nmga-libcouchbase-2.9.2
```
