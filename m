From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: 2.18 -> 2.19
Date: Fri, 17 Aug 2018 06:17:13 +0000
Message-ID: <45193.c413768795@nixpkgs.nixlore.dev>
In-Reply-To: <45193@nixpkgs.nixlore.dev>
References: <45193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45193#issuecomment-413768795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45193&attempt_id=e75c8791-7373-4e78-bd2e-32ccf360a084)

Attempted: libblockdev

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nmnrnlpbjbvdirx4g5yn6i0syn20l725-libblockdev-2.19-dev
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmnrnlpbjbvdirx4g5yn6i0syn20l725-libblockdev-2.19-dev/lib
patching script interpreter paths in /nix/store/nmnrnlpbjbvdirx4g5yn6i0syn20l725-libblockdev-2.19-dev
checking for references to /build in /nix/store/nmnrnlpbjbvdirx4g5yn6i0syn20l725-libblockdev-2.19-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/7k2pgl8zr4h0ibyh4z1whwamw80nlyav-libblockdev-2.19-devdoc
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7k2pgl8zr4h0ibyh4z1whwamw80nlyav-libblockdev-2.19-devdoc
checking for references to /build in /nix/store/7k2pgl8zr4h0ibyh4z1whwamw80nlyav-libblockdev-2.19-devdoc...
/nix/store/hm0sk72znvfwkmyqwmak46f3cykwa2bf-libblockdev-2.19
```
