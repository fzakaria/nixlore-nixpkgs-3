From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jl: 0.0.4 -> 0.0.5
Date: Thu, 31 May 2018 17:20:27 +0000
Message-ID: <41319.c393607871@nixpkgs.nixlore.dev>
In-Reply-To: <41319@nixpkgs.nixlore.dev>
References: <41319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41319#issuecomment-393607871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41319&attempt_id=b5ac9fc4-a01b-4724-b142-3fd7049ac4e5)

Attempted: jl

Partial log (click to expand)
```
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0s6fq1mdy79y57shs4x3cmv0a44bvfmp-jl-0.0.5/lib  /nix/store/0s6fq1mdy79y57shs4x3cmv0a44bvfmp-jl-0.0.5/bin
patching script interpreter paths in /nix/store/0s6fq1mdy79y57shs4x3cmv0a44bvfmp-jl-0.0.5
checking for references to /build in /nix/store/0s6fq1mdy79y57shs4x3cmv0a44bvfmp-jl-0.0.5...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/bf737803pv60p5gjn9hsbv0pj4fbm00k-jl-0.0.5-doc
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bf737803pv60p5gjn9hsbv0pj4fbm00k-jl-0.0.5-doc
checking for references to /build in /nix/store/bf737803pv60p5gjn9hsbv0pj4fbm00k-jl-0.0.5-doc...
/nix/store/0s6fq1mdy79y57shs4x3cmv0a44bvfmp-jl-0.0.5
```
