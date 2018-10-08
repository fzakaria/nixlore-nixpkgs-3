From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.6.1 -> 0.6.2
Date: Mon, 08 Oct 2018 01:40:58 +0000
Message-ID: <48027.c427704789@nixpkgs.nixlore.dev>
In-Reply-To: <48027@nixpkgs.nixlore.dev>
References: <48027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48027#issuecomment-427704789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48027&attempt_id=984bf277-c3ff-4184-830c-4ff5364557fc)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hsmck87vnscmkabl31cj1gi468ldwl10-nheko-0.6.2
shrinking /nix/store/hsmck87vnscmkabl31cj1gi468ldwl10-nheko-0.6.2/bin/nheko
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hsmck87vnscmkabl31cj1gi468ldwl10-nheko-0.6.2/bin
patching script interpreter paths in /nix/store/hsmck87vnscmkabl31cj1gi468ldwl10-nheko-0.6.2
checking for references to /build in /nix/store/hsmck87vnscmkabl31cj1gi468ldwl10-nheko-0.6.2...
postPatchMkspecs
/nix/store/hsmck87vnscmkabl31cj1gi468ldwl10-nheko-0.6.2
```
