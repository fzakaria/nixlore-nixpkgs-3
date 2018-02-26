From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.8 -> 1.1.9
Date: Mon, 26 Feb 2018 09:48:40 +0000
Message-ID: <35649.c368445204@nixpkgs.nixlore.dev>
In-Reply-To: <35649@nixpkgs.nixlore.dev>
References: <35649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35649#issuecomment-368445204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35649&attempt_id=f0d7c9ed-315a-44eb-ad9c-285f194c1c80)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wsdhzc9cj8bnaap43wi7dxn95gqbmkhc-fluidsynth-1.1.9
shrinking /nix/store/wsdhzc9cj8bnaap43wi7dxn95gqbmkhc-fluidsynth-1.1.9/bin/fluidsynth
shrinking /nix/store/wsdhzc9cj8bnaap43wi7dxn95gqbmkhc-fluidsynth-1.1.9/lib64/libfluidsynth.so.1.7.0
gzipping man pages under /nix/store/wsdhzc9cj8bnaap43wi7dxn95gqbmkhc-fluidsynth-1.1.9/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wsdhzc9cj8bnaap43wi7dxn95gqbmkhc-fluidsynth-1.1.9/lib64  /nix/store/wsdhzc9cj8bnaap43wi7dxn95gqbmkhc-fluidsynth-1.1.9/bin 
patching script interpreter paths in /nix/store/wsdhzc9cj8bnaap43wi7dxn95gqbmkhc-fluidsynth-1.1.9
checking for references to /tmp/nix-build-fluidsynth-1.1.9.drv-0 in /nix/store/wsdhzc9cj8bnaap43wi7dxn95gqbmkhc-fluidsynth-1.1.9...
moving /nix/store/wsdhzc9cj8bnaap43wi7dxn95gqbmkhc-fluidsynth-1.1.9/lib64/* to /nix/store/wsdhzc9cj8bnaap43wi7dxn95gqbmkhc-fluidsynth-1.1.9/lib
/nix/store/wsdhzc9cj8bnaap43wi7dxn95gqbmkhc-fluidsynth-1.1.9
```
