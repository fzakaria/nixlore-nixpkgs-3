From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctags: fix source url
Date: Sat, 02 Jun 2018 02:12:31 +0000
Message-ID: <41382.c394049411@nixpkgs.nixlore.dev>
In-Reply-To: <41382@nixpkgs.nixlore.dev>
References: <41382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41382#issuecomment-394049411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41382&attempt_id=02ce08f8-0b92-490e-ac1d-9ecc2d55f51c)

Attempted: ctags

Partial log (click to expand)
```
cp ./ctags.1 /nix/store/l6lzqggbm85gbjif54qpsnmdxfwvf84n-ctags-5.8/share/man/man1/ctags.1  &&  chmod 644 /nix/store/l6lzqggbm85gbjif54qpsnmdxfwvf84n-ctags-5.8/share/man/man1/ctags.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l6lzqggbm85gbjif54qpsnmdxfwvf84n-ctags-5.8
shrinking /nix/store/l6lzqggbm85gbjif54qpsnmdxfwvf84n-ctags-5.8/bin/ctags
gzipping man pages under /nix/store/l6lzqggbm85gbjif54qpsnmdxfwvf84n-ctags-5.8/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6lzqggbm85gbjif54qpsnmdxfwvf84n-ctags-5.8/bin
patching script interpreter paths in /nix/store/l6lzqggbm85gbjif54qpsnmdxfwvf84n-ctags-5.8
checking for references to /build in /nix/store/l6lzqggbm85gbjif54qpsnmdxfwvf84n-ctags-5.8...
/nix/store/l6lzqggbm85gbjif54qpsnmdxfwvf84n-ctags-5.8
```
