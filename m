From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smenu: 0.9.13 -> 0.9.14
Date: Thu, 06 Sep 2018 19:35:52 +0000
Message-ID: <46189.c419215622@nixpkgs.nixlore.dev>
In-Reply-To: <46189@nixpkgs.nixlore.dev>
References: <46189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46189#issuecomment-419215622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46189&attempt_id=c4fda77a-d8c4-4b54-833d-cef4a79d4896)

Attempted: smenu

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pb6bp3ixmgcngnp80m3v0x68yz7vr3xy-smenu-0.9.14
shrinking /nix/store/pb6bp3ixmgcngnp80m3v0x68yz7vr3xy-smenu-0.9.14/bin/smenu
gzipping man pages under /nix/store/pb6bp3ixmgcngnp80m3v0x68yz7vr3xy-smenu-0.9.14/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pb6bp3ixmgcngnp80m3v0x68yz7vr3xy-smenu-0.9.14/bin
patching script interpreter paths in /nix/store/pb6bp3ixmgcngnp80m3v0x68yz7vr3xy-smenu-0.9.14
checking for references to /build in /nix/store/pb6bp3ixmgcngnp80m3v0x68yz7vr3xy-smenu-0.9.14...
/nix/store/pb6bp3ixmgcngnp80m3v0x68yz7vr3xy-smenu-0.9.14
```
