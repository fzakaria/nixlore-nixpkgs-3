From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.0.7 -> 1.1.0, according changes
Date: Fri, 27 Apr 2018 18:56:22 +0000
Message-ID: <39512.c385062976@nixpkgs.nixlore.dev>
In-Reply-To: <39512@nixpkgs.nixlore.dev>
References: <39512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39512#issuecomment-385062976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39512&attempt_id=72328f80-5ec3-4833-b789-078af65cdaba)

Attempted: handbrake

Partial log (click to expand)
```
Wrapping program /nix/store/0q4ipzra882s55hf386y0sc01jnfrxn1-handbrake-1.1.0/bin/HandBrakeCLI
Wrapping program /nix/store/0q4ipzra882s55hf386y0sc01jnfrxn1-handbrake-1.1.0/bin/ghb
shrinking RPATHs of ELF executables and libraries in /nix/store/0q4ipzra882s55hf386y0sc01jnfrxn1-handbrake-1.1.0
shrinking /nix/store/0q4ipzra882s55hf386y0sc01jnfrxn1-handbrake-1.1.0/bin/.HandBrakeCLI-wrapped
shrinking /nix/store/0q4ipzra882s55hf386y0sc01jnfrxn1-handbrake-1.1.0/bin/.ghb-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0q4ipzra882s55hf386y0sc01jnfrxn1-handbrake-1.1.0/bin
patching script interpreter paths in /nix/store/0q4ipzra882s55hf386y0sc01jnfrxn1-handbrake-1.1.0
checking for references to /build in /nix/store/0q4ipzra882s55hf386y0sc01jnfrxn1-handbrake-1.1.0...
/nix/store/0q4ipzra882s55hf386y0sc01jnfrxn1-handbrake-1.1.0
```
