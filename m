From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update gambit and gerbil to new upstream releases
Date: Mon, 19 Nov 2018 17:17:02 +0000
Message-ID: <50741.c439971462@nixpkgs.nixlore.dev>
In-Reply-To: <50741@nixpkgs.nixlore.dev>
References: <50741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50741#issuecomment-439971462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50741&attempt_id=e5783334-0146-4eee-8b5f-118e603674d9)

Attempted: gambit, gerbil

Partial log (click to expand)
```
shrinking /nix/store/lks1pqv1ywb0mrdbrcfnz9rnjf8sa2sz-gerbil-0.14/lib/gerbil/compiler/optimize-ann__0.o1
shrinking /nix/store/lks1pqv1ywb0mrdbrcfnz9rnjf8sa2sz-gerbil-0.14/lib/gerbil/compiler/optimize-ann__rt.o1
shrinking /nix/store/lks1pqv1ywb0mrdbrcfnz9rnjf8sa2sz-gerbil-0.14/lib/gerbil/compiler/driver__rt.o1
shrinking /nix/store/lks1pqv1ywb0mrdbrcfnz9rnjf8sa2sz-gerbil-0.14/lib/gerbil/core$_expander-runtime___rt.o1
shrinking /nix/store/lks1pqv1ywb0mrdbrcfnz9rnjf8sa2sz-gerbil-0.14/lib/gerbil/core$_sugar_$_sugar_1___rt.o1
patching script interpreter paths in /nix/store/lks1pqv1ywb0mrdbrcfnz9rnjf8sa2sz-gerbil-0.14
checking for references to /build in /nix/store/lks1pqv1ywb0mrdbrcfnz9rnjf8sa2sz-gerbil-0.14...
cannot link '/nix/store/.links/1qvw97zv42c9d3361alg8fnnyc8fwg5k7hrcygai5mpkk1k0g0l1' to '/nix/store/lks1pqv1ywb0mrdbrcfnz9rnjf8sa2sz-gerbil-0.14/lib/gerbil/compiler/ssxi__rt.o1': No space left on device
/nix/store/qszxycm1zb0z0gnyw8ik6hmxr6q9dnax-gambit-4.9.1
/nix/store/lks1pqv1ywb0mrdbrcfnz9rnjf8sa2sz-gerbil-0.14
```
