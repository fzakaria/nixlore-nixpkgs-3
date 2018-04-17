From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplenote: 1.0.6 -> 1.1.3
Date: Tue, 17 Apr 2018 13:39:41 +0000
Message-ID: <39067.c381995870@nixpkgs.nixlore.dev>
In-Reply-To: <39067@nixpkgs.nixlore.dev>
References: <39067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39067#issuecomment-381995870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39067&attempt_id=ea3e5a8c-4379-4b37-a9f1-59740a355bc0)

Attempted: simplenote

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/i5x5vsvkp3zhhw8q3xa0z1h1f6b6dgpp-simplenote-1.1.3
shrinking /nix/store/i5x5vsvkp3zhhw8q3xa0z1h1f6b6dgpp-simplenote-1.1.3/share/simplenote/simplenote
shrinking /nix/store/i5x5vsvkp3zhhw8q3xa0z1h1f6b6dgpp-simplenote-1.1.3/share/simplenote/libffmpeg.so
shrinking /nix/store/i5x5vsvkp3zhhw8q3xa0z1h1f6b6dgpp-simplenote-1.1.3/share/simplenote/libnode.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i5x5vsvkp3zhhw8q3xa0z1h1f6b6dgpp-simplenote-1.1.3/bin
patching script interpreter paths in /nix/store/i5x5vsvkp3zhhw8q3xa0z1h1f6b6dgpp-simplenote-1.1.3
/nix/store/i5x5vsvkp3zhhw8q3xa0z1h1f6b6dgpp-simplenote-1.1.3/share/simplenote/resources/app/node_modules/node-uuid/benchmark/bench.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/i5x5vsvkp3zhhw8q3xa0z1h1f6b6dgpp-simplenote-1.1.3...
/nix/store/i5x5vsvkp3zhhw8q3xa0z1h1f6b6dgpp-simplenote-1.1.3
```
