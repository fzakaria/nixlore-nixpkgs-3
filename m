From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libais: 0.16 -> 0.17
Date: Fri, 30 Mar 2018 15:53:37 +0000
Message-ID: <37876.c377555409@nixpkgs.nixlore.dev>
In-Reply-To: <37876@nixpkgs.nixlore.dev>
References: <37876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37876#issuecomment-377555409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37876&attempt_id=09bf4a80-f359-4cf0-a828-e5fbb4068e15)

Attempted: python2.pkgs.libais, python3.pkgs.libais

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lj3bzlc1j56247sbm69h0l1ik1h9ksqn-python3.6-libais-0.17
shrinking /nix/store/lj3bzlc1j56247sbm69h0l1ik1h9ksqn-python3.6-libais-0.17/lib/python3.6/site-packages/_ais.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lj3bzlc1j56247sbm69h0l1ik1h9ksqn-python3.6-libais-0.17/lib  /nix/store/lj3bzlc1j56247sbm69h0l1ik1h9ksqn-python3.6-libais-0.17/bin
patching script interpreter paths in /nix/store/lj3bzlc1j56247sbm69h0l1ik1h9ksqn-python3.6-libais-0.17
checking for references to /build in /nix/store/lj3bzlc1j56247sbm69h0l1ik1h9ksqn-python3.6-libais-0.17...
wrapping `/nix/store/lj3bzlc1j56247sbm69h0l1ik1h9ksqn-python3.6-libais-0.17/bin/libais_stats'...
wrapping `/nix/store/lj3bzlc1j56247sbm69h0l1ik1h9ksqn-python3.6-libais-0.17/bin/aisdecode'...
/nix/store/s8gb6khpaqygbxf7paf4mrha5dk4r8cv-python2.7-libais-0.17
/nix/store/lj3bzlc1j56247sbm69h0l1ik1h9ksqn-python3.6-libais-0.17
```
