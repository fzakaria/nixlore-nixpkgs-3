From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dico: 2.5 -> 2.6
Date: Fri, 31 Aug 2018 02:28:35 +0000
Message-ID: <45837.c417530885@nixpkgs.nixlore.dev>
In-Reply-To: <45837@nixpkgs.nixlore.dev>
References: <45837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45837#issuecomment-417530885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45837&attempt_id=4f42aa00-68f7-4477-9ca7-07dcf751b5f6)

Attempted: dico

Partial log (click to expand)
```
shrinking /nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6/lib/dico/gcide.so
shrinking /nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6/lib/dico/dictorg.so
shrinking /nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6/lib/dico/echo.so
shrinking /nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6/lib/libdico.so.1.0.0
gzipping man pages under /nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6/lib  /nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6/libexec  /nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6/bin
patching script interpreter paths in /nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6
checking for references to /build in /nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6...
/nix/store/nsbj7qxfy4saagwp0gfw5c4nncndri5b-dico-2.6
```
