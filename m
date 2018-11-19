From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.11 -> 2.0.1
Date: Mon, 19 Nov 2018 21:47:19 +0000
Message-ID: <50780.c440053252@nixpkgs.nixlore.dev>
In-Reply-To: <50780@nixpkgs.nixlore.dev>
References: <50780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50780#issuecomment-440053252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50780&attempt_id=6da00841-1ed9-4a1c-88bc-77b95c69b0e1)

Attempted: fluidsynth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/srmaqidc4vv1iiak83v4pk33bk8vg5x8-fluidsynth-2.0.1
shrinking /nix/store/srmaqidc4vv1iiak83v4pk33bk8vg5x8-fluidsynth-2.0.1/bin/fluidsynth
shrinking /nix/store/srmaqidc4vv1iiak83v4pk33bk8vg5x8-fluidsynth-2.0.1/lib64/libfluidsynth.so.2.0.1
gzipping man pages under /nix/store/srmaqidc4vv1iiak83v4pk33bk8vg5x8-fluidsynth-2.0.1/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/srmaqidc4vv1iiak83v4pk33bk8vg5x8-fluidsynth-2.0.1/lib64  /nix/store/srmaqidc4vv1iiak83v4pk33bk8vg5x8-fluidsynth-2.0.1/bin
patching script interpreter paths in /nix/store/srmaqidc4vv1iiak83v4pk33bk8vg5x8-fluidsynth-2.0.1
checking for references to /build/ in /nix/store/srmaqidc4vv1iiak83v4pk33bk8vg5x8-fluidsynth-2.0.1...
moving /nix/store/srmaqidc4vv1iiak83v4pk33bk8vg5x8-fluidsynth-2.0.1/lib64/* to /nix/store/srmaqidc4vv1iiak83v4pk33bk8vg5x8-fluidsynth-2.0.1/lib
/nix/store/srmaqidc4vv1iiak83v4pk33bk8vg5x8-fluidsynth-2.0.1
```
