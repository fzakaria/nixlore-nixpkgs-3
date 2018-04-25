From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Wed, 25 Apr 2018 07:18:19 +0000
Message-ID: <39464.c384184895@nixpkgs.nixlore.dev>
In-Reply-To: <39464@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#issuecomment-384184895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39464&attempt_id=f5e035ce-ebb8-41e7-bb23-b9093d253c97)

Attempted: hello

Partial log (click to expand)
```
make[1]: Leaving directory '/build/hello-2.10'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/80p7kj1a8lwaip48ssa5nry120flq6l4-hello-2.10
shrinking /nix/store/80p7kj1a8lwaip48ssa5nry120flq6l4-hello-2.10/bin/hello
gzipping man pages under /nix/store/80p7kj1a8lwaip48ssa5nry120flq6l4-hello-2.10/share/man/
strip is /nix/store/0ll7k5c24dr5dx9cq7g7nbiviy1ql340-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/80p7kj1a8lwaip48ssa5nry120flq6l4-hello-2.10/bin
patching script interpreter paths in /nix/store/80p7kj1a8lwaip48ssa5nry120flq6l4-hello-2.10
checking for references to /build in /nix/store/80p7kj1a8lwaip48ssa5nry120flq6l4-hello-2.10...
/nix/store/80p7kj1a8lwaip48ssa5nry120flq6l4-hello-2.10
```
