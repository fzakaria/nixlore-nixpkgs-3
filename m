From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtchan: Fixes build from Qt upgrade.
Date: Wed, 05 Sep 2018 02:30:03 +0000
Message-ID: <46082.c418579433@nixpkgs.nixlore.dev>
In-Reply-To: <46082@nixpkgs.nixlore.dev>
References: <46082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46082#issuecomment-418579433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46082&attempt_id=444d2e8f-5bed-4698-bc17-da55f2609bc3)

Attempted: qtchan

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nybsdcwrdbi7krpvjw8jy3ilkl92d0vg-qtchan-0.100
shrinking /nix/store/nybsdcwrdbi7krpvjw8jy3ilkl92d0vg-qtchan-0.100/bin/.qtchan-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nybsdcwrdbi7krpvjw8jy3ilkl92d0vg-qtchan-0.100/bin
patching script interpreter paths in /nix/store/nybsdcwrdbi7krpvjw8jy3ilkl92d0vg-qtchan-0.100
checking for references to /build in /nix/store/nybsdcwrdbi7krpvjw8jy3ilkl92d0vg-qtchan-0.100...
postPatchMkspecs
postPatchMkspecs
/nix/store/nybsdcwrdbi7krpvjw8jy3ilkl92d0vg-qtchan-0.100
```
