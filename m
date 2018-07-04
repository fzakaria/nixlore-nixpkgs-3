From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.mlt: 6.8.0 -> 6.10.0
Date: Wed, 04 Jul 2018 04:10:34 +0000
Message-ID: <42976.c402357640@nixpkgs.nixlore.dev>
In-Reply-To: <42976@nixpkgs.nixlore.dev>
References: <42976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42976#issuecomment-402357640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42976&attempt_id=3f617f46-8af7-44ec-bab3-e6b745fc9b67)

Attempted: libsForQt5.mlt

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jfzwhslr6ndh2wc4bl3vdm4kdk2xdk7a-mlt-6.10.0/lib  /nix/store/jfzwhslr6ndh2wc4bl3vdm4kdk2xdk7a-mlt-6.10.0/bin
patching script interpreter paths in /nix/store/jfzwhslr6ndh2wc4bl3vdm4kdk2xdk7a-mlt-6.10.0
checking for references to /build in /nix/store/jfzwhslr6ndh2wc4bl3vdm4kdk2xdk7a-mlt-6.10.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/6vdzmgvpqc4c8nb07nc2vha3zdnwj7yx-mlt-6.10.0-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6vdzmgvpqc4c8nb07nc2vha3zdnwj7yx-mlt-6.10.0-dev/lib
patching script interpreter paths in /nix/store/6vdzmgvpqc4c8nb07nc2vha3zdnwj7yx-mlt-6.10.0-dev
checking for references to /build in /nix/store/6vdzmgvpqc4c8nb07nc2vha3zdnwj7yx-mlt-6.10.0-dev...
postPatchMkspecs
```
