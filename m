From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.6.0 -> 0.6.1
Date: Wed, 26 Sep 2018 19:03:40 +0000
Message-ID: <47402.c424833262@nixpkgs.nixlore.dev>
In-Reply-To: <47402@nixpkgs.nixlore.dev>
References: <47402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47402#issuecomment-424833262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47402&attempt_id=382d3e35-a016-4c94-a7aa-3b6f9030a459)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a6b8xfas7vq32kdryjhphj7w5cl1i36m-nheko-0.6.1
shrinking /nix/store/a6b8xfas7vq32kdryjhphj7w5cl1i36m-nheko-0.6.1/bin/nheko
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a6b8xfas7vq32kdryjhphj7w5cl1i36m-nheko-0.6.1/bin
patching script interpreter paths in /nix/store/a6b8xfas7vq32kdryjhphj7w5cl1i36m-nheko-0.6.1
checking for references to /build in /nix/store/a6b8xfas7vq32kdryjhphj7w5cl1i36m-nheko-0.6.1...
postPatchMkspecs
/nix/store/a6b8xfas7vq32kdryjhphj7w5cl1i36m-nheko-0.6.1
```
