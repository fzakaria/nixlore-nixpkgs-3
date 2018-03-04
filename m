From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpredict:_Added_hamlib_to_buildInputs_to_contro?= =?utf-8?q?l_radios,_and_wrapped_=E2=80=A6?=
Date: Sun, 04 Mar 2018 05:38:29 +0000
Message-ID: <36280.c370203715@nixpkgs.nixlore.dev>
In-Reply-To: <36280@nixpkgs.nixlore.dev>
References: <36280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36280#issuecomment-370203715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36280&attempt_id=b2d425e5-2119-4b5e-bec2-b1e2ce60c22a)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/alka87v9hq4864nxdgfsp8fg42rk7k5y-gpredict-2.2.1/bin/gpredict
shrinking RPATHs of ELF executables and libraries in /nix/store/alka87v9hq4864nxdgfsp8fg42rk7k5y-gpredict-2.2.1
shrinking /nix/store/alka87v9hq4864nxdgfsp8fg42rk7k5y-gpredict-2.2.1/bin/.gpredict-wrapped
gzipping man pages under /nix/store/alka87v9hq4864nxdgfsp8fg42rk7k5y-gpredict-2.2.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/alka87v9hq4864nxdgfsp8fg42rk7k5y-gpredict-2.2.1/bin 
patching script interpreter paths in /nix/store/alka87v9hq4864nxdgfsp8fg42rk7k5y-gpredict-2.2.1
checking for references to /tmp/nix-build-gpredict-2.2.1.drv-0 in /nix/store/alka87v9hq4864nxdgfsp8fg42rk7k5y-gpredict-2.2.1...
```
