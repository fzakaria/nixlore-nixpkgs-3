From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkperf: init at 0.40.0
Date: Thu, 12 Jul 2018 22:51:38 +0000
Message-ID: <43443.c404674873@nixpkgs.nixlore.dev>
In-Reply-To: <43443@nixpkgs.nixlore.dev>
References: <43443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43443#issuecomment-404674873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43443&attempt_id=566bb042-be42-4ccd-854e-f2876e4123db)

Attempted: gtkperf

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
moving /nix/store/3j6dpg5h5hn6c4f79908q3ngyjdp56h2-gtkperf-0.40.0/doc to /nix/store/3j6dpg5h5hn6c4f79908q3ngyjdp56h2-gtkperf-0.40.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/3j6dpg5h5hn6c4f79908q3ngyjdp56h2-gtkperf-0.40.0
shrinking /nix/store/3j6dpg5h5hn6c4f79908q3ngyjdp56h2-gtkperf-0.40.0/bin/gtkperf
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3j6dpg5h5hn6c4f79908q3ngyjdp56h2-gtkperf-0.40.0/bin
patching script interpreter paths in /nix/store/3j6dpg5h5hn6c4f79908q3ngyjdp56h2-gtkperf-0.40.0
checking for references to /build in /nix/store/3j6dpg5h5hn6c4f79908q3ngyjdp56h2-gtkperf-0.40.0...
/nix/store/3j6dpg5h5hn6c4f79908q3ngyjdp56h2-gtkperf-0.40.0
```
