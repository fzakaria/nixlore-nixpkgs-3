From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.11 -> 2.0.1
Date: Sat, 10 Nov 2018 07:20:31 +0000
Message-ID: <50129.c437564514@nixpkgs.nixlore.dev>
In-Reply-To: <50129@nixpkgs.nixlore.dev>
References: <50129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50129#issuecomment-437564514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50129&attempt_id=589f6343-f825-4e26-ac8a-d1d65e534e1e)

Attempted: fluidsynth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5bq90ihwm71sr5hvgwk6vxng4azb9j21-fluidsynth-2.0.1
shrinking /nix/store/5bq90ihwm71sr5hvgwk6vxng4azb9j21-fluidsynth-2.0.1/bin/fluidsynth
shrinking /nix/store/5bq90ihwm71sr5hvgwk6vxng4azb9j21-fluidsynth-2.0.1/lib64/libfluidsynth.so.2.0.1
gzipping man pages under /nix/store/5bq90ihwm71sr5hvgwk6vxng4azb9j21-fluidsynth-2.0.1/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5bq90ihwm71sr5hvgwk6vxng4azb9j21-fluidsynth-2.0.1/lib64  /nix/store/5bq90ihwm71sr5hvgwk6vxng4azb9j21-fluidsynth-2.0.1/bin
patching script interpreter paths in /nix/store/5bq90ihwm71sr5hvgwk6vxng4azb9j21-fluidsynth-2.0.1
checking for references to /build in /nix/store/5bq90ihwm71sr5hvgwk6vxng4azb9j21-fluidsynth-2.0.1...
moving /nix/store/5bq90ihwm71sr5hvgwk6vxng4azb9j21-fluidsynth-2.0.1/lib64/* to /nix/store/5bq90ihwm71sr5hvgwk6vxng4azb9j21-fluidsynth-2.0.1/lib
/nix/store/5bq90ihwm71sr5hvgwk6vxng4azb9j21-fluidsynth-2.0.1
```
