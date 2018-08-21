From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elm 0.19
Date: Tue, 21 Aug 2018 22:05:12 +0000
Message-ID: <45448.c414837295@nixpkgs.nixlore.dev>
In-Reply-To: <45448@nixpkgs.nixlore.dev>
References: <45448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45448#issuecomment-414837295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45448&attempt_id=863ca5f0-9aae-4dc2-91bb-98c2da2cb5cd)

Attempted: elmPackages.elm

Partial log (click to expand)
```
Warning: The directory
/nix/store/mxf0w34cilwvmfgjkpd4mcip8r7mrqqz-elm-0.19.0/bin is not in the
system search path.
post-installation fixup
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/mxf0w34cilwvmfgjkpd4mcip8r7mrqqz-elm-0.19.0/lib  /nix/store/mxf0w34cilwvmfgjkpd4mcip8r7mrqqz-elm-0.19.0/bin
patching script interpreter paths in /nix/store/mxf0w34cilwvmfgjkpd4mcip8r7mrqqz-elm-0.19.0
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/v8k3qy98jcfmpwgwd8p9cawyg4wkdacf-elm-0.19.0-doc
/nix/store/mxf0w34cilwvmfgjkpd4mcip8r7mrqqz-elm-0.19.0
```
