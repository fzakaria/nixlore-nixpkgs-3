From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagemon: 0.01.13 -> 0.01.14
Date: Wed, 11 Jul 2018 08:56:53 +0000
Message-ID: <43330.c404096041@nixpkgs.nixlore.dev>
In-Reply-To: <43330@nixpkgs.nixlore.dev>
References: <43330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43330#issuecomment-404096041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43330&attempt_id=ddacaab0-a247-41d0-a0b4-d050ad9ed81d)

Attempted: pagemon

Partial log (click to expand)
```
cp pagemon.8.gz /nix/store/kjlih67vggx1ci3rf7v3i4cnsncx77qz-pagemon-0.01.14/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kjlih67vggx1ci3rf7v3i4cnsncx77qz-pagemon-0.01.14
shrinking /nix/store/kjlih67vggx1ci3rf7v3i4cnsncx77qz-pagemon-0.01.14/bin/pagemon
gzipping man pages under /nix/store/kjlih67vggx1ci3rf7v3i4cnsncx77qz-pagemon-0.01.14/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kjlih67vggx1ci3rf7v3i4cnsncx77qz-pagemon-0.01.14/bin
patching script interpreter paths in /nix/store/kjlih67vggx1ci3rf7v3i4cnsncx77qz-pagemon-0.01.14
checking for references to /build in /nix/store/kjlih67vggx1ci3rf7v3i4cnsncx77qz-pagemon-0.01.14...
/nix/store/kjlih67vggx1ci3rf7v3i4cnsncx77qz-pagemon-0.01.14
```
