From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: 1.6.6 -> 1.6.7
Date: Thu, 05 Apr 2018 08:49:37 +0000
Message-ID: <38190.c378864832@nixpkgs.nixlore.dev>
In-Reply-To: <38190@nixpkgs.nixlore.dev>
References: <38190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38190#issuecomment-378864832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38190&attempt_id=13162f18-c296-41ed-b402-fcc32c8be576)

Attempted: openfst

Partial log (click to expand)
```
shrinking /nix/store/5brxmclnh9pf1q9jwj7mbqifzxys64mr-openfst-1.6.7/bin/fstcompile
shrinking /nix/store/5brxmclnh9pf1q9jwj7mbqifzxys64mr-openfst-1.6.7/bin/fstclosure
shrinking /nix/store/5brxmclnh9pf1q9jwj7mbqifzxys64mr-openfst-1.6.7/bin/fstarcsort
shrinking /nix/store/5brxmclnh9pf1q9jwj7mbqifzxys64mr-openfst-1.6.7/lib/libfstscript.so.10.0.0
shrinking /nix/store/5brxmclnh9pf1q9jwj7mbqifzxys64mr-openfst-1.6.7/lib/libfst.so.10.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5brxmclnh9pf1q9jwj7mbqifzxys64mr-openfst-1.6.7/lib  /nix/store/5brxmclnh9pf1q9jwj7mbqifzxys64mr-openfst-1.6.7/bin
patching script interpreter paths in /nix/store/5brxmclnh9pf1q9jwj7mbqifzxys64mr-openfst-1.6.7
checking for references to /build in /nix/store/5brxmclnh9pf1q9jwj7mbqifzxys64mr-openfst-1.6.7...
/nix/store/5brxmclnh9pf1q9jwj7mbqifzxys64mr-openfst-1.6.7
```
