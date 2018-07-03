From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: init at 2018-07-01
Date: Tue, 03 Jul 2018 02:24:04 +0000
Message-ID: <42824.c401993323@nixpkgs.nixlore.dev>
In-Reply-To: <42824@nixpkgs.nixlore.dev>
References: <42824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42824#issuecomment-401993323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42824&attempt_id=665f0ca7-0b3b-4f05-b73a-e63d398f1aa5)

Attempted: libfive

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/91ccwivhasqxd8vbfj57hv0ckqy7hgvm-libfive-2018-07-01
shrinking /nix/store/91ccwivhasqxd8vbfj57hv0ckqy7hgvm-libfive-2018-07-01/bin/Studio
shrinking /nix/store/91ccwivhasqxd8vbfj57hv0ckqy7hgvm-libfive-2018-07-01/lib/libfive.so
shrinking /nix/store/91ccwivhasqxd8vbfj57hv0ckqy7hgvm-libfive-2018-07-01/lib/libfive-guile.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/91ccwivhasqxd8vbfj57hv0ckqy7hgvm-libfive-2018-07-01/lib  /nix/store/91ccwivhasqxd8vbfj57hv0ckqy7hgvm-libfive-2018-07-01/bin
patching script interpreter paths in /nix/store/91ccwivhasqxd8vbfj57hv0ckqy7hgvm-libfive-2018-07-01
checking for references to /build in /nix/store/91ccwivhasqxd8vbfj57hv0ckqy7hgvm-libfive-2018-07-01...
postPatchMkspecs
/nix/store/91ccwivhasqxd8vbfj57hv0ckqy7hgvm-libfive-2018-07-01
```
