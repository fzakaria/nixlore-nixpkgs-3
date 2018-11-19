From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.5.0 -> 1.5.1
Date: Mon, 19 Nov 2018 12:34:07 +0000
Message-ID: <50715.c439878248@nixpkgs.nixlore.dev>
In-Reply-To: <50715@nixpkgs.nixlore.dev>
References: <50715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50715#issuecomment-439878248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50715&attempt_id=0227144d-0231-45f6-86ab-c7512fe4294e)

Attempted: imlib2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/slbq8ij20szdpcmb6ar15a2l5f1dynpn-imlib2-1.5.1/lib
patching script interpreter paths in /nix/store/slbq8ij20szdpcmb6ar15a2l5f1dynpn-imlib2-1.5.1
checking for references to /build/ in /nix/store/slbq8ij20szdpcmb6ar15a2l5f1dynpn-imlib2-1.5.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/s39393i28mk8f9arizbqb7rl2gbgh77z-imlib2-1.5.1-dev
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s39393i28mk8f9arizbqb7rl2gbgh77z-imlib2-1.5.1-dev/lib  /nix/store/s39393i28mk8f9arizbqb7rl2gbgh77z-imlib2-1.5.1-dev/bin
patching script interpreter paths in /nix/store/s39393i28mk8f9arizbqb7rl2gbgh77z-imlib2-1.5.1-dev
/nix/store/s39393i28mk8f9arizbqb7rl2gbgh77z-imlib2-1.5.1-dev/bin/imlib2-config: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/s39393i28mk8f9arizbqb7rl2gbgh77z-imlib2-1.5.1-dev...
/nix/store/amybxmd5qpyfpcfwn85br9zikdp1dnpy-imlib2-1.5.1-bin
```
