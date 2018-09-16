From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Elm: widen language-glsl dependency, pick up minor updates
Date: Sun, 16 Sep 2018 01:08:22 +0000
Message-ID: <46710.c421665517@nixpkgs.nixlore.dev>
In-Reply-To: <46710@nixpkgs.nixlore.dev>
References: <46710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46710#issuecomment-421665517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46710&attempt_id=45f76689-580b-4a93-b32d-4f6938270951)

Attempted: elmPackages.elm

Partial log (click to expand)
```
shrinking /nix/store/wv7pbi364s7v0bjrk0jhgpjba9w51dk4-elm-0.19.0/bin/.elm-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wv7pbi364s7v0bjrk0jhgpjba9w51dk4-elm-0.19.0/bin
patching script interpreter paths in /nix/store/wv7pbi364s7v0bjrk0jhgpjba9w51dk4-elm-0.19.0
checking for references to /build in /nix/store/wv7pbi364s7v0bjrk0jhgpjba9w51dk4-elm-0.19.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/92xbdwih8nbf6kxw1ixlgkiig77jyhq1-elm-0.19.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/92xbdwih8nbf6kxw1ixlgkiig77jyhq1-elm-0.19.0-doc
checking for references to /build in /nix/store/92xbdwih8nbf6kxw1ixlgkiig77jyhq1-elm-0.19.0-doc...
/nix/store/wv7pbi364s7v0bjrk0jhgpjba9w51dk4-elm-0.19.0
```
