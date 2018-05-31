From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.0.4 -> 3.0.5
Date: Thu, 31 May 2018 08:17:20 +0000
Message-ID: <41302.c393450784@nixpkgs.nixlore.dev>
In-Reply-To: <41302@nixpkgs.nixlore.dev>
References: <41302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41302#issuecomment-393450784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41302&attempt_id=a523d7a1-6e70-4fe7-aacf-3b5d240672cc)

Attempted: bison

Partial log (click to expand)
```
make[1]: Leaving directory '/build/bison-3.0.5'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q481pyq4xd66jis7wdcfjy3dldch0vwl-bison-3.0.5
shrinking /nix/store/q481pyq4xd66jis7wdcfjy3dldch0vwl-bison-3.0.5/bin/bison
gzipping man pages under /nix/store/q481pyq4xd66jis7wdcfjy3dldch0vwl-bison-3.0.5/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q481pyq4xd66jis7wdcfjy3dldch0vwl-bison-3.0.5/lib  /nix/store/q481pyq4xd66jis7wdcfjy3dldch0vwl-bison-3.0.5/bin
patching script interpreter paths in /nix/store/q481pyq4xd66jis7wdcfjy3dldch0vwl-bison-3.0.5
/nix/store/q481pyq4xd66jis7wdcfjy3dldch0vwl-bison-3.0.5/bin/yacc: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/q481pyq4xd66jis7wdcfjy3dldch0vwl-bison-3.0.5...
```
