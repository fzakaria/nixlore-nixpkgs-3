From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 21.0.2 -> 21.0.3
Date: Fri, 09 Mar 2018 12:15:54 +0000
Message-ID: <36632.c371797192@nixpkgs.nixlore.dev>
In-Reply-To: <36632@nixpkgs.nixlore.dev>
References: <36632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36632#issuecomment-371797192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36632&attempt_id=4fde3768-bfb2-4d43-8e27-97c00bf1b332)

Partial log (click to expand)
```
shrinking /nix/store/f600v8k119a2l3hscik6xsbsvz3w4jx8-obs-studio-21.0.3/lib/obs-plugins/obs-filters.so
shrinking /nix/store/f600v8k119a2l3hscik6xsbsvz3w4jx8-obs-studio-21.0.3/lib/obs-plugins/image-source.so
shrinking /nix/store/f600v8k119a2l3hscik6xsbsvz3w4jx8-obs-studio-21.0.3/lib/libobs.so.0
shrinking /nix/store/f600v8k119a2l3hscik6xsbsvz3w4jx8-obs-studio-21.0.3/lib/libobsglad.so.0
shrinking /nix/store/f600v8k119a2l3hscik6xsbsvz3w4jx8-obs-studio-21.0.3/share/obs/obs-plugins/obs-ffmpeg/ffmpeg-mux
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f600v8k119a2l3hscik6xsbsvz3w4jx8-obs-studio-21.0.3/lib  /nix/store/f600v8k119a2l3hscik6xsbsvz3w4jx8-obs-studio-21.0.3/bin 
patching script interpreter paths in /nix/store/f600v8k119a2l3hscik6xsbsvz3w4jx8-obs-studio-21.0.3
checking for references to /tmp/nix-build-obs-studio-21.0.3.drv-0 in /nix/store/f600v8k119a2l3hscik6xsbsvz3w4jx8-obs-studio-21.0.3...
postPatchMkspecs
```
