From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.1.1 -> 4.1.3
Date: Wed, 03 Oct 2018 17:04:30 +0000
Message-ID: <47776.c426716846@nixpkgs.nixlore.dev>
In-Reply-To: <47776@nixpkgs.nixlore.dev>
References: <47776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47776#issuecomment-426716846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47776&attempt_id=7712dbf5-52ce-4fb0-8faa-0c7ff9cb40e2)

Attempted: krita

Partial log (click to expand)
```
shrinking /nix/store/hm5c1nfs1z1apy53xnhha8jq6giszzm7-krita-4.1.3/lib/libkritaimage.so.17.0.0
shrinking /nix/store/hm5c1nfs1z1apy53xnhha8jq6giszzm7-krita-4.1.3/lib/libkritacolor.so.17.0.0
shrinking /nix/store/hm5c1nfs1z1apy53xnhha8jq6giszzm7-krita-4.1.3/lib/libkritaversion.so.17.0.0
shrinking /nix/store/hm5c1nfs1z1apy53xnhha8jq6giszzm7-krita-4.1.3/lib/libkritaflake.so.17.0.0
shrinking /nix/store/hm5c1nfs1z1apy53xnhha8jq6giszzm7-krita-4.1.3/bin/krita
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hm5c1nfs1z1apy53xnhha8jq6giszzm7-krita-4.1.3/lib  /nix/store/hm5c1nfs1z1apy53xnhha8jq6giszzm7-krita-4.1.3/bin
patching script interpreter paths in /nix/store/hm5c1nfs1z1apy53xnhha8jq6giszzm7-krita-4.1.3
checking for references to /build in /nix/store/hm5c1nfs1z1apy53xnhha8jq6giszzm7-krita-4.1.3...
postPatchMkspecs
```
