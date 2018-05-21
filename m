From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.0.2 -> 4.0.3
Date: Mon, 21 May 2018 01:47:59 +0000
Message-ID: <40854.c390531887@nixpkgs.nixlore.dev>
In-Reply-To: <40854@nixpkgs.nixlore.dev>
References: <40854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40854#issuecomment-390531887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40854&attempt_id=f044d1f6-b52b-4190-ab49-31ceeca40404)

Attempted: krita

Partial log (click to expand)
```
shrinking /nix/store/603q26b9pswma12ypz68l39jqyrxbvvy-krita-4.0.3/lib/libkritatextlayout.so.16.0.0
shrinking /nix/store/603q26b9pswma12ypz68l39jqyrxbvvy-krita-4.0.3/lib/libkritatext.so.16.0.0
shrinking /nix/store/603q26b9pswma12ypz68l39jqyrxbvvy-krita-4.0.3/lib/libkritalibkra.so.16.0.0
shrinking /nix/store/603q26b9pswma12ypz68l39jqyrxbvvy-krita-4.0.3/lib/libkritalibpaintop.so.16.0.0
shrinking /nix/store/603q26b9pswma12ypz68l39jqyrxbvvy-krita-4.0.3/bin/krita
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/603q26b9pswma12ypz68l39jqyrxbvvy-krita-4.0.3/lib  /nix/store/603q26b9pswma12ypz68l39jqyrxbvvy-krita-4.0.3/bin
patching script interpreter paths in /nix/store/603q26b9pswma12ypz68l39jqyrxbvvy-krita-4.0.3
checking for references to /build in /nix/store/603q26b9pswma12ypz68l39jqyrxbvvy-krita-4.0.3...
postPatchMkspecs
```
