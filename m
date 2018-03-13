From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.nevow: fix build, 0.14.2->0.14.3
Date: Tue, 13 Mar 2018 23:35:46 +0000
Message-ID: <36944.c372855026@nixpkgs.nixlore.dev>
In-Reply-To: <36944@nixpkgs.nixlore.dev>
References: <36944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36944#issuecomment-372855026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36944&attempt_id=f9a0a19a-a7d7-4986-9fb3-510321a645c8)

Attempted: python27Packages.nevow

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/ijm42mycjmx7vpb7qa24a9wihl19441r-python2.7-nevow-0.14.2/doc to /nix/store/ijm42mycjmx7vpb7qa24a9wihl19441r-python2.7-nevow-0.14.2/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/ijm42mycjmx7vpb7qa24a9wihl19441r-python2.7-nevow-0.14.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ijm42mycjmx7vpb7qa24a9wihl19441r-python2.7-nevow-0.14.2/lib  /nix/store/ijm42mycjmx7vpb7qa24a9wihl19441r-python2.7-nevow-0.14.2/bin
patching script interpreter paths in /nix/store/ijm42mycjmx7vpb7qa24a9wihl19441r-python2.7-nevow-0.14.2
checking for references to /build in /nix/store/ijm42mycjmx7vpb7qa24a9wihl19441r-python2.7-nevow-0.14.2...
wrapping `/nix/store/ijm42mycjmx7vpb7qa24a9wihl19441r-python2.7-nevow-0.14.2/bin/nevow-xmlgettext'...
wrapping `/nix/store/ijm42mycjmx7vpb7qa24a9wihl19441r-python2.7-nevow-0.14.2/bin/nit'...
/nix/store/ijm42mycjmx7vpb7qa24a9wihl19441r-python2.7-nevow-0.14.2
```
