From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csv2svn: 2.4.0 -> 2.5.0
Date: Tue, 02 Oct 2018 07:09:06 +0000
Message-ID: <47635.c426171408@nixpkgs.nixlore.dev>
In-Reply-To: <47635@nixpkgs.nixlore.dev>
References: <47635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47635#issuecomment-426171408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47635&attempt_id=b58d7e1f-d9b8-4849-8fe6-a5c5b80651b8)

Attempted: cvs2svn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l9d2lzpfbcnkwg849h2lyqwkbcq3cjdk-cvs2svn-2.5.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9d2lzpfbcnkwg849h2lyqwkbcq3cjdk-cvs2svn-2.5.0/lib  /nix/store/l9d2lzpfbcnkwg849h2lyqwkbcq3cjdk-cvs2svn-2.5.0/bin
patching script interpreter paths in /nix/store/l9d2lzpfbcnkwg849h2lyqwkbcq3cjdk-cvs2svn-2.5.0
checking for references to /build in /nix/store/l9d2lzpfbcnkwg849h2lyqwkbcq3cjdk-cvs2svn-2.5.0...
wrapping `/nix/store/l9d2lzpfbcnkwg849h2lyqwkbcq3cjdk-cvs2svn-2.5.0/bin/.cvs2git-wrapped'...
wrapping `/nix/store/l9d2lzpfbcnkwg849h2lyqwkbcq3cjdk-cvs2svn-2.5.0/bin/.cvs2svn-wrapped'...
wrapping `/nix/store/l9d2lzpfbcnkwg849h2lyqwkbcq3cjdk-cvs2svn-2.5.0/bin/.cvs2bzr-wrapped'...
/nix/store/l9d2lzpfbcnkwg849h2lyqwkbcq3cjdk-cvs2svn-2.5.0
```
