From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python36Packages.qtconsole: 4.4.2 -> 4.4.3
Date: Sun, 18 Nov 2018 14:31:13 +0000
Message-ID: <50590.c439697226@nixpkgs.nixlore.dev>
In-Reply-To: <50590@nixpkgs.nixlore.dev>
References: <50590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50590#issuecomment-439697226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50590&attempt_id=8fe3e68b-ad1e-44f2-92c1-3cd2fda4c242)

Attempted: python36Packages.qtconsole

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ipri2r17amw6rr0nm9fb3g9m70inwi7a-python3.6-qtconsole-4.4.3
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ipri2r17amw6rr0nm9fb3g9m70inwi7a-python3.6-qtconsole-4.4.3/lib  /nix/store/ipri2r17amw6rr0nm9fb3g9m70inwi7a-python3.6-qtconsole-4.4.3/bin
patching script interpreter paths in /nix/store/ipri2r17amw6rr0nm9fb3g9m70inwi7a-python3.6-qtconsole-4.4.3
checking for references to /build in /nix/store/ipri2r17amw6rr0nm9fb3g9m70inwi7a-python3.6-qtconsole-4.4.3...
wrapping `/nix/store/ipri2r17amw6rr0nm9fb3g9m70inwi7a-python3.6-qtconsole-4.4.3/bin/jupyter-qtconsole'...
postPatchMkspecs
/nix/store/ipri2r17amw6rr0nm9fb3g9m70inwi7a-python3.6-qtconsole-4.4.3
```
