From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 22.0.2 -> 22.0.3
Date: Wed, 03 Oct 2018 13:34:25 +0000
Message-ID: <47756.c426639154@nixpkgs.nixlore.dev>
In-Reply-To: <47756@nixpkgs.nixlore.dev>
References: <47756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47756#issuecomment-426639154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47756&attempt_id=6e3b8a9c-6ece-41b6-9a2c-9ef70195f072)

Attempted: obs-studio

Partial log (click to expand)
```
shrinking /nix/store/yqzxizrdk9bhmmxczffjqvxx64f2h0z6-obs-studio-22.0.3/lib/libobsglad.so.0
shrinking /nix/store/yqzxizrdk9bhmmxczffjqvxx64f2h0z6-obs-studio-22.0.3/lib/libobs-frontend-api.so.0.0
shrinking /nix/store/yqzxizrdk9bhmmxczffjqvxx64f2h0z6-obs-studio-22.0.3/lib/libobs.so.0
shrinking /nix/store/yqzxizrdk9bhmmxczffjqvxx64f2h0z6-obs-studio-22.0.3/share/obs/obs-plugins/obs-ffmpeg/ffmpeg-mux
shrinking /nix/store/yqzxizrdk9bhmmxczffjqvxx64f2h0z6-obs-studio-22.0.3/bin/.obs-wrapped
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yqzxizrdk9bhmmxczffjqvxx64f2h0z6-obs-studio-22.0.3/lib  /nix/store/yqzxizrdk9bhmmxczffjqvxx64f2h0z6-obs-studio-22.0.3/bin
patching script interpreter paths in /nix/store/yqzxizrdk9bhmmxczffjqvxx64f2h0z6-obs-studio-22.0.3
checking for references to /build in /nix/store/yqzxizrdk9bhmmxczffjqvxx64f2h0z6-obs-studio-22.0.3...
postPatchMkspecs
```
