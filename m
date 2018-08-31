From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perl: Text-Unaccent: fixup build
Date: Fri, 31 Aug 2018 10:25:39 +0000
Message-ID: <45768.c417622369@nixpkgs.nixlore.dev>
In-Reply-To: <45768@nixpkgs.nixlore.dev>
References: <45768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45768#issuecomment-417622369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45768&attempt_id=05cfe58d-fc61-4537-ae35-26f1b9190719)

Attempted: perlPackages.TextUnaccent

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nbhr7lyb3lsh78zifb3zwzcqjsqfjnvr-perl5.28.0-Text-Unaccent-1.08/lib
patching script interpreter paths in /nix/store/nbhr7lyb3lsh78zifb3zwzcqjsqfjnvr-perl5.28.0-Text-Unaccent-1.08
checking for references to /build in /nix/store/nbhr7lyb3lsh78zifb3zwzcqjsqfjnvr-perl5.28.0-Text-Unaccent-1.08...
shrinking RPATHs of ELF executables and libraries in /nix/store/g0h8sgm22wahz7w2fxh78335qi4n4pwn-perl5.28.0-Text-Unaccent-1.08-devdoc
gzipping man pages under /nix/store/g0h8sgm22wahz7w2fxh78335qi4n4pwn-perl5.28.0-Text-Unaccent-1.08-devdoc/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g0h8sgm22wahz7w2fxh78335qi4n4pwn-perl5.28.0-Text-Unaccent-1.08-devdoc
checking for references to /build in /nix/store/g0h8sgm22wahz7w2fxh78335qi4n4pwn-perl5.28.0-Text-Unaccent-1.08-devdoc...
/nix/store/nbhr7lyb3lsh78zifb3zwzcqjsqfjnvr-perl5.28.0-Text-Unaccent-1.08
```
