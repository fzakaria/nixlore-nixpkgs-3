From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: add darwin support
Date: Sun, 12 Aug 2018 22:45:30 +0000
Message-ID: <44953.c412377099@nixpkgs.nixlore.dev>
In-Reply-To: <44953@nixpkgs.nixlore.dev>
References: <44953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44953#issuecomment-412377099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44953&attempt_id=4c78b62f-754e-405e-8a37-957a46369d2f)

Attempted: jameica

Partial log (click to expand)
```
sub_jar_sign:

BUILD SUCCESSFUL
Total time: 3 seconds
installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2by7qs6an0kyrsydhsln1vxm57bx2hk6-jameica-2.8.1-449/lib  /nix/store/2by7qs6an0kyrsydhsln1vxm57bx2hk6-jameica-2.8.1-449/libexec  /nix/store/2by7qs6an0kyrsydhsln1vxm57bx2hk6-jameica-2.8.1-449/bin
patching script interpreter paths in /nix/store/2by7qs6an0kyrsydhsln1vxm57bx2hk6-jameica-2.8.1-449
/nix/store/2by7qs6an0kyrsydhsln1vxm57bx2hk6-jameica-2.8.1-449
```
