From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 22:08:24 +0000
Message-ID: <45679.c416385128@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416385128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45679&attempt_id=438cf553-73f3-4b54-968d-8545392228b2)

Attempted: boost

Partial log (click to expand)
```
/nix/store/jgcsj7msdwix7gn1q1px5j8hmp80whf5-boost-1.67_0/lib/libboost_math_tr1.dylib: fixing dylib
/nix/store/jgcsj7msdwix7gn1q1px5j8hmp80whf5-boost-1.67_0/lib/libboost_atomic.dylib: fixing dylib
/nix/store/jgcsj7msdwix7gn1q1px5j8hmp80whf5-boost-1.67_0/lib/libboost_date_time.dylib: fixing dylib
/nix/store/jgcsj7msdwix7gn1q1px5j8hmp80whf5-boost-1.67_0/lib/libboost_system.dylib: fixing dylib
/nix/store/jgcsj7msdwix7gn1q1px5j8hmp80whf5-boost-1.67_0/lib/libboost_math_c99.dylib: fixing dylib
/nix/store/jgcsj7msdwix7gn1q1px5j8hmp80whf5-boost-1.67_0/lib/libboost_chrono.dylib: fixing dylib
/nix/store/jgcsj7msdwix7gn1q1px5j8hmp80whf5-boost-1.67_0/lib/libboost_context.dylib: fixing dylib
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ndxcl6p3c774v63zsz2i2d1c23qi0dj8-boost-1.67_0-dev
/nix/store/jgcsj7msdwix7gn1q1px5j8hmp80whf5-boost-1.67_0
```
