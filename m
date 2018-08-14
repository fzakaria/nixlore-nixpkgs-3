From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zn_poly: Add darwin support
Date: Tue, 14 Aug 2018 08:16:15 +0000
Message-ID: <45010.c412792060@nixpkgs.nixlore.dev>
In-Reply-To: <45010@nixpkgs.nixlore.dev>
References: <45010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45010#issuecomment-412792060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45010&attempt_id=08ebedda-8c26-4aa8-bc8c-984af12607b5)

Attempted: zn_poly

Partial log (click to expand)
```
zn_array_mul_fft_dft()... ok
zn_array_invert()... ok

All tests passed.
installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7y6cxdjb0fplgr7glfrksd11qy6ivq6g-zn_poly-0.9/lib
patching script interpreter paths in /nix/store/7y6cxdjb0fplgr7glfrksd11qy6ivq6g-zn_poly-0.9
/nix/store/7y6cxdjb0fplgr7glfrksd11qy6ivq6g-zn_poly-0.9
```
