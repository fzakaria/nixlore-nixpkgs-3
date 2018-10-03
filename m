From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-format: 0.8.0 -> 0.8.1
Date: Wed, 03 Oct 2018 19:28:56 +0000
Message-ID: <47651.c426767824@nixpkgs.nixlore.dev>
In-Reply-To: <47651@nixpkgs.nixlore.dev>
References: <47651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47651#issuecomment-426767824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47651&attempt_id=53e8b116-c7fe-41cd-8737-ed03c551d525)

Attempted: elmPackages.elm-format

Partial log (click to expand)
```
shrinking /nix/store/ycgksjr6f5hmggijwjy3z8kd4a440x9s-elm-format-0.8.1/bin/elm-format
shrinking /nix/store/ycgksjr6f5hmggijwjy3z8kd4a440x9s-elm-format-0.8.1/lib/ghc-8.2.2/x86_64-linux-ghc-8.2.2/elm-format-0.8.1-7j79M9xPhUa9jLBEDFxezN/HSelm-format-0.8.1-7j79M9xPhUa9jLBEDFxezN.o
wrong ELF type
shrinking /nix/store/ycgksjr6f5hmggijwjy3z8kd4a440x9s-elm-format-0.8.1/lib/ghc-8.2.2/x86_64-linux-ghc-8.2.2/libHSelm-format-0.8.1-7j79M9xPhUa9jLBEDFxezN-ghc8.2.2.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ycgksjr6f5hmggijwjy3z8kd4a440x9s-elm-format-0.8.1/lib  /nix/store/ycgksjr6f5hmggijwjy3z8kd4a440x9s-elm-format-0.8.1/bin
patching script interpreter paths in /nix/store/ycgksjr6f5hmggijwjy3z8kd4a440x9s-elm-format-0.8.1
checking for references to /build in /nix/store/ycgksjr6f5hmggijwjy3z8kd4a440x9s-elm-format-0.8.1...
wrong ELF type
/nix/store/ycgksjr6f5hmggijwjy3z8kd4a440x9s-elm-format-0.8.1
```
