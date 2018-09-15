From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Elm: widen language-glsl dependency, pick up minor updates
Date: Sat, 15 Sep 2018 22:30:50 +0000
Message-ID: <46710.c421646146@nixpkgs.nixlore.dev>
In-Reply-To: <46710@nixpkgs.nixlore.dev>
References: <46710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46710#issuecomment-421646146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46710&attempt_id=d056e0cc-dc93-4ba0-9d4f-e7005e28762a)

Attempted: elmPackages.elm

Partial log (click to expand)
```
Warning: The directory
/nix/store/zw6x3v0gpaa5ardbvb01gdy8xxm9881m-elm-0.19.0/bin is not in the
system search path.
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zw6x3v0gpaa5ardbvb01gdy8xxm9881m-elm-0.19.0/lib  /nix/store/zw6x3v0gpaa5ardbvb01gdy8xxm9881m-elm-0.19.0/bin
patching script interpreter paths in /nix/store/zw6x3v0gpaa5ardbvb01gdy8xxm9881m-elm-0.19.0
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/x5wkr3gp1pf4nb2gn4x35nljgnwrxh9c-elm-0.19.0-doc
/nix/store/zw6x3v0gpaa5ardbvb01gdy8xxm9881m-elm-0.19.0
```
