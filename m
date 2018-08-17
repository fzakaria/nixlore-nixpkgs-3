From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.2.5 -> 2.2.6
Date: Fri, 17 Aug 2018 11:01:35 +0000
Message-ID: <45237.c413831483@nixpkgs.nixlore.dev>
In-Reply-To: <45237@nixpkgs.nixlore.dev>
References: <45237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45237#issuecomment-413831483
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45237&attempt_id=98ad242b-1584-4e85-85f7-57521697a657)

Attempted: expat

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/2vvishmzwpa1qdlswyg28i4l420x3hfc-expat-2.2.6/lib
patching script interpreter paths in /nix/store/2vvishmzwpa1qdlswyg28i4l420x3hfc-expat-2.2.6
checking for references to /build in /nix/store/2vvishmzwpa1qdlswyg28i4l420x3hfc-expat-2.2.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/q5d3mslwx807g1wgl5wa78948pc7y5gq-expat-2.2.6-dev
shrinking /nix/store/q5d3mslwx807g1wgl5wa78948pc7y5gq-expat-2.2.6-dev/bin/xmlwf
gzipping man pages under /nix/store/q5d3mslwx807g1wgl5wa78948pc7y5gq-expat-2.2.6-dev/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q5d3mslwx807g1wgl5wa78948pc7y5gq-expat-2.2.6-dev/lib  /nix/store/q5d3mslwx807g1wgl5wa78948pc7y5gq-expat-2.2.6-dev/bin
patching script interpreter paths in /nix/store/q5d3mslwx807g1wgl5wa78948pc7y5gq-expat-2.2.6-dev
checking for references to /build in /nix/store/q5d3mslwx807g1wgl5wa78948pc7y5gq-expat-2.2.6-dev...
```
