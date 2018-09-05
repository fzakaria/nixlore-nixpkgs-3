From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtchan: Fixes build from Qt upgrade.
Date: Wed, 05 Sep 2018 02:30:55 +0000
Message-ID: <46082.c418579578@nixpkgs.nixlore.dev>
In-Reply-To: <46082@nixpkgs.nixlore.dev>
References: <46082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46082#issuecomment-418579578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46082&attempt_id=20a9033e-eb1b-4c5a-b009-79849c67b2e2)

Attempted: qtchan

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y20jkchcnkgqfa4ddhynb7rmm8wlcakm-qtchan-0.100
shrinking /nix/store/y20jkchcnkgqfa4ddhynb7rmm8wlcakm-qtchan-0.100/bin/.qtchan-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y20jkchcnkgqfa4ddhynb7rmm8wlcakm-qtchan-0.100/bin
patching script interpreter paths in /nix/store/y20jkchcnkgqfa4ddhynb7rmm8wlcakm-qtchan-0.100
checking for references to /build in /nix/store/y20jkchcnkgqfa4ddhynb7rmm8wlcakm-qtchan-0.100...
postPatchMkspecs
postPatchMkspecs
/nix/store/y20jkchcnkgqfa4ddhynb7rmm8wlcakm-qtchan-0.100
```
