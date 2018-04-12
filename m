From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Thu, 12 Apr 2018 09:47:16 +0000
Message-ID: <38642.c380744065@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-380744065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38642&attempt_id=f46d76a7-206e-4838-8c02-08c65d8a84e2)

Attempted: guake

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/y8qd7crxgaggm3jm6ymxlyrzr7k003bh-guake-3.1.0/bin/guake
shrinking RPATHs of ELF executables and libraries in /nix/store/y8qd7crxgaggm3jm6ymxlyrzr7k003bh-guake-3.1.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y8qd7crxgaggm3jm6ymxlyrzr7k003bh-guake-3.1.0/lib  /nix/store/y8qd7crxgaggm3jm6ymxlyrzr7k003bh-guake-3.1.0/bin
patching script interpreter paths in /nix/store/y8qd7crxgaggm3jm6ymxlyrzr7k003bh-guake-3.1.0
checking for references to /tmp/nix-build-guake-3.1.0.drv-0 in /nix/store/y8qd7crxgaggm3jm6ymxlyrzr7k003bh-guake-3.1.0...
wrapping `/nix/store/y8qd7crxgaggm3jm6ymxlyrzr7k003bh-guake-3.1.0/bin/.guake-wrapped'...
/nix/store/y8qd7crxgaggm3jm6ymxlyrzr7k003bh-guake-3.1.0
```
