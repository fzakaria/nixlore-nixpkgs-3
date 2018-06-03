From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration-ghc-8.4.x: bump to dhall_1_14_0
Date: Sun, 03 Jun 2018 10:00:36 +0000
Message-ID: <41334.c394150824@nixpkgs.nixlore.dev>
In-Reply-To: <41334@nixpkgs.nixlore.dev>
References: <41334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41334#issuecomment-394150824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41334&attempt_id=22ee8448-6756-4c92-ba6f-f59f50b60954)

Attempted: haskell.packages.ghc843.dhall

Partial log (click to expand)
```
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zlb1cq1ck7484rlm6skavjs46grvsplj-dhall-1.14.0/lib  /nix/store/zlb1cq1ck7484rlm6skavjs46grvsplj-dhall-1.14.0/bin
patching script interpreter paths in /nix/store/zlb1cq1ck7484rlm6skavjs46grvsplj-dhall-1.14.0
checking for references to /build in /nix/store/zlb1cq1ck7484rlm6skavjs46grvsplj-dhall-1.14.0...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/9nv6xkip4hb59y248lr00avphiixis4y-dhall-1.14.0-doc
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9nv6xkip4hb59y248lr00avphiixis4y-dhall-1.14.0-doc
checking for references to /build in /nix/store/9nv6xkip4hb59y248lr00avphiixis4y-dhall-1.14.0-doc...
/nix/store/zlb1cq1ck7484rlm6skavjs46grvsplj-dhall-1.14.0
```
