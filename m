From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler_utils: 0.66.0 -> 0.67.0
Date: Mon, 30 Jul 2018 21:29:49 +0000
Message-ID: <43915.c409017831@nixpkgs.nixlore.dev>
In-Reply-To: <43915@nixpkgs.nixlore.dev>
References: <43915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43915#issuecomment-409017831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43915&attempt_id=f4e8dac1-0586-479a-acf8-4ff44062ae53)

Attempted: poppler_utils

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vzi167cq7mf0nyc145pk0b4qdz6kp1d-poppler-utils-0.67.0/lib  /nix/store/9vzi167cq7mf0nyc145pk0b4qdz6kp1d-poppler-utils-0.67.0/bin
patching script interpreter paths in /nix/store/9vzi167cq7mf0nyc145pk0b4qdz6kp1d-poppler-utils-0.67.0
checking for references to /build in /nix/store/9vzi167cq7mf0nyc145pk0b4qdz6kp1d-poppler-utils-0.67.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/r18dbl124kvaf8l83hrmird5al2jpbga-poppler-utils-0.67.0-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r18dbl124kvaf8l83hrmird5al2jpbga-poppler-utils-0.67.0-dev/lib
patching script interpreter paths in /nix/store/r18dbl124kvaf8l83hrmird5al2jpbga-poppler-utils-0.67.0-dev
checking for references to /build in /nix/store/r18dbl124kvaf8l83hrmird5al2jpbga-poppler-utils-0.67.0-dev...
/nix/store/9vzi167cq7mf0nyc145pk0b4qdz6kp1d-poppler-utils-0.67.0
```
