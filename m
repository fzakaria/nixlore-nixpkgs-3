From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.cvxopt: 1.2.1 -> 1.2.2
Date: Tue, 20 Nov 2018 12:59:32 +0000
Message-ID: <49994.c440264854@nixpkgs.nixlore.dev>
In-Reply-To: <49994@nixpkgs.nixlore.dev>
References: <49994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49994#issuecomment-440264854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49994&attempt_id=206af935-214c-4632-8f98-e3991aaa78aa)

Attempted: suitesparse

Partial log (click to expand)
```
shrinking /nix/store/i5iqdd4y450x69idx7xh9f75gasgndjn-suitesparse-5.3.0/lib/libcamd.so.2.4.6
shrinking /nix/store/i5iqdd4y450x69idx7xh9f75gasgndjn-suitesparse-5.3.0/lib/libccolamd.so.2.9.6
shrinking /nix/store/i5iqdd4y450x69idx7xh9f75gasgndjn-suitesparse-5.3.0/lib/libbtf.so.1.2.6
shrinking /nix/store/i5iqdd4y450x69idx7xh9f75gasgndjn-suitesparse-5.3.0/lib/libamd.so.2.4.6
shrinking /nix/store/i5iqdd4y450x69idx7xh9f75gasgndjn-suitesparse-5.3.0/lib/libmetis.so
shrinking /nix/store/i5iqdd4y450x69idx7xh9f75gasgndjn-suitesparse-5.3.0/lib/libsuitesparseconfig.so.5.3.0
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i5iqdd4y450x69idx7xh9f75gasgndjn-suitesparse-5.3.0/lib
patching script interpreter paths in /nix/store/i5iqdd4y450x69idx7xh9f75gasgndjn-suitesparse-5.3.0
checking for references to /build in /nix/store/i5iqdd4y450x69idx7xh9f75gasgndjn-suitesparse-5.3.0...
```
