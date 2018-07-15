From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.13.5 -> 2.14.5
Date: Sun, 15 Jul 2018 16:19:59 +0000
Message-ID: <43570.c405102003@nixpkgs.nixlore.dev>
In-Reply-To: <43570@nixpkgs.nixlore.dev>
References: <43570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43570#issuecomment-405102003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43570&attempt_id=4f66c9ee-cb5e-4600-a223-ae77ece77a55)

Attempted: flexget

Partial log (click to expand)
```
/build/FlexGet-2.14.5
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q8jw12gsj2r1pjrly266yg07drbvj3v9-FlexGet-2.14.5
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q8jw12gsj2r1pjrly266yg07drbvj3v9-FlexGet-2.14.5/lib  /nix/store/q8jw12gsj2r1pjrly266yg07drbvj3v9-FlexGet-2.14.5/bin
patching script interpreter paths in /nix/store/q8jw12gsj2r1pjrly266yg07drbvj3v9-FlexGet-2.14.5
checking for references to /build in /nix/store/q8jw12gsj2r1pjrly266yg07drbvj3v9-FlexGet-2.14.5...
wrapping `/nix/store/q8jw12gsj2r1pjrly266yg07drbvj3v9-FlexGet-2.14.5/bin/flexget'...
wrapping `/nix/store/q8jw12gsj2r1pjrly266yg07drbvj3v9-FlexGet-2.14.5/bin/flexget-headless'...
```
