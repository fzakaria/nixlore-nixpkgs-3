From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.8.1 -> 3.10.0
Date: Wed, 04 Jul 2018 04:57:01 +0000
Message-ID: <42979.c402363053@nixpkgs.nixlore.dev>
In-Reply-To: <42979@nixpkgs.nixlore.dev>
References: <42979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42979#issuecomment-402363053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42979&attempt_id=8e35a474-5132-479a-a69a-fbe04721c4b2)

Attempted: nomacs

Partial log (click to expand)
```
shrinking /nix/store/q71m1n5mjk79cas4z1f27hf7z529i3i1-nomacs-3.10.0/bin/.nomacs-wrapped
shrinking /nix/store/q71m1n5mjk79cas4z1f27hf7z529i3i1-nomacs-3.10.0/lib/libnomacsCore.so.3.10.0
gzipping man pages under /nix/store/q71m1n5mjk79cas4z1f27hf7z529i3i1-nomacs-3.10.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q71m1n5mjk79cas4z1f27hf7z529i3i1-nomacs-3.10.0/lib  /nix/store/q71m1n5mjk79cas4z1f27hf7z529i3i1-nomacs-3.10.0/bin
patching script interpreter paths in /nix/store/q71m1n5mjk79cas4z1f27hf7z529i3i1-nomacs-3.10.0
checking for references to /build in /nix/store/q71m1n5mjk79cas4z1f27hf7z529i3i1-nomacs-3.10.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/q71m1n5mjk79cas4z1f27hf7z529i3i1-nomacs-3.10.0
```
