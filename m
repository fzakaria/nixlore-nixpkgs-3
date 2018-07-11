From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2goclient: 4.1.2.0 -> 4.1.2.1
Date: Wed, 11 Jul 2018 04:37:02 +0000
Message-ID: <43316.c404042596@nixpkgs.nixlore.dev>
In-Reply-To: <43316@nixpkgs.nixlore.dev>
References: <43316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43316#issuecomment-404042596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43316&attempt_id=da581cf0-49cf-45f9-bef9-e3ea06eb980e)

Attempted: x2goclient

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iv8x72jr9spvxsaan6j5zdvxbpwql4d0-x2goclient-4.1.2.1
shrinking /nix/store/iv8x72jr9spvxsaan6j5zdvxbpwql4d0-x2goclient-4.1.2.1/bin/.x2goclient-wrapped
gzipping man pages under /nix/store/iv8x72jr9spvxsaan6j5zdvxbpwql4d0-x2goclient-4.1.2.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iv8x72jr9spvxsaan6j5zdvxbpwql4d0-x2goclient-4.1.2.1/bin
patching script interpreter paths in /nix/store/iv8x72jr9spvxsaan6j5zdvxbpwql4d0-x2goclient-4.1.2.1
checking for references to /build in /nix/store/iv8x72jr9spvxsaan6j5zdvxbpwql4d0-x2goclient-4.1.2.1...
postPatchMkspecs
/nix/store/iv8x72jr9spvxsaan6j5zdvxbpwql4d0-x2goclient-4.1.2.1
```
