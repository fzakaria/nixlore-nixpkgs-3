From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 22.0.2 -> 22.0.3
Date: Tue, 09 Oct 2018 09:23:18 +0000
Message-ID: <47756.c428122858@nixpkgs.nixlore.dev>
In-Reply-To: <47756@nixpkgs.nixlore.dev>
References: <47756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47756#issuecomment-428122858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47756&attempt_id=e0b42745-bcda-447c-93be-16e81be60fc7)

Attempted: obs-studio

Partial log (click to expand)
```
shrinking /nix/store/kh307q4x9pp73qf7z3qfj30783gjlvx8-obs-studio-22.0.3/lib/obs-plugins/image-source.so
shrinking /nix/store/kh307q4x9pp73qf7z3qfj30783gjlvx8-obs-studio-22.0.3/lib/obs-plugins/obs-ffmpeg.so
shrinking /nix/store/kh307q4x9pp73qf7z3qfj30783gjlvx8-obs-studio-22.0.3/lib/libobs-frontend-api.so.0.0
shrinking /nix/store/kh307q4x9pp73qf7z3qfj30783gjlvx8-obs-studio-22.0.3/bin/.obs-wrapped
shrinking /nix/store/kh307q4x9pp73qf7z3qfj30783gjlvx8-obs-studio-22.0.3/share/obs/obs-plugins/obs-ffmpeg/ffmpeg-mux
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kh307q4x9pp73qf7z3qfj30783gjlvx8-obs-studio-22.0.3/lib  /nix/store/kh307q4x9pp73qf7z3qfj30783gjlvx8-obs-studio-22.0.3/bin
patching script interpreter paths in /nix/store/kh307q4x9pp73qf7z3qfj30783gjlvx8-obs-studio-22.0.3
checking for references to /build in /nix/store/kh307q4x9pp73qf7z3qfj30783gjlvx8-obs-studio-22.0.3...
postPatchMkspecs
```
