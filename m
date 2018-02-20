From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: init at 0.6.0
Date: Tue, 20 Feb 2018 22:15:07 +0000
Message-ID: <35226.c367139450@nixpkgs.nixlore.dev>
In-Reply-To: <35226@nixpkgs.nixlore.dev>
References: <35226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35226#issuecomment-367139450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35226&attempt_id=1fc70675-05ad-4d84-8e23-160058ace121)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/virglrenderer-0.6.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z1x1jpd8a9lz7khy78pavy2i8d6sbjym-virglrenderer-0.6.0
shrinking /nix/store/z1x1jpd8a9lz7khy78pavy2i8d6sbjym-virglrenderer-0.6.0/lib/libvirglrenderer.so.0.2.0
shrinking /nix/store/z1x1jpd8a9lz7khy78pavy2i8d6sbjym-virglrenderer-0.6.0/bin/virgl_test_server
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z1x1jpd8a9lz7khy78pavy2i8d6sbjym-virglrenderer-0.6.0/lib  /nix/store/z1x1jpd8a9lz7khy78pavy2i8d6sbjym-virglrenderer-0.6.0/bin
patching script interpreter paths in /nix/store/z1x1jpd8a9lz7khy78pavy2i8d6sbjym-virglrenderer-0.6.0
checking for references to /build in /nix/store/z1x1jpd8a9lz7khy78pavy2i8d6sbjym-virglrenderer-0.6.0...
/nix/store/z1x1jpd8a9lz7khy78pavy2i8d6sbjym-virglrenderer-0.6.0
```
