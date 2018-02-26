From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boolstuff: 0.1.15 -> 0.1.16
Date: Mon, 26 Feb 2018 01:55:16 +0000
Message-ID: <35565.c368368437@nixpkgs.nixlore.dev>
In-Reply-To: <35565@nixpkgs.nixlore.dev>
References: <35565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35565#issuecomment-368368437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35565&attempt_id=0fb81198-2782-4b04-a683-a2bb25322d12)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ji68d52l18c35b8j96naan8ippmm4zqw-boolstuff-0.1.16
shrinking /nix/store/ji68d52l18c35b8j96naan8ippmm4zqw-boolstuff-0.1.16/bin/booldnf
shrinking /nix/store/ji68d52l18c35b8j96naan8ippmm4zqw-boolstuff-0.1.16/lib/libboolstuff-0.1.so.0.0.0
gzipping man pages under /nix/store/ji68d52l18c35b8j96naan8ippmm4zqw-boolstuff-0.1.16/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ji68d52l18c35b8j96naan8ippmm4zqw-boolstuff-0.1.16/lib  /nix/store/ji68d52l18c35b8j96naan8ippmm4zqw-boolstuff-0.1.16/bin 
patching script interpreter paths in /nix/store/ji68d52l18c35b8j96naan8ippmm4zqw-boolstuff-0.1.16
checking for references to /tmp/nix-build-boolstuff-0.1.16.drv-0 in /nix/store/ji68d52l18c35b8j96naan8ippmm4zqw-boolstuff-0.1.16...
/nix/store/ji68d52l18c35b8j96naan8ippmm4zqw-boolstuff-0.1.16
```
