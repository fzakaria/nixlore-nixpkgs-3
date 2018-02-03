From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astyle: 2.05.1 -> 3.1
Date: Sat, 03 Feb 2018 20:05:30 +0000
Message-ID: <34563.c362850072@nixpkgs.nixlore.dev>
In-Reply-To: <34563@nixpkgs.nixlore.dev>
References: <34563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34563#issuecomment-362850072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34563&attempt_id=98503b1d-c78d-457e-9377-feb276fed474)

Partial log (click to expand)
```
install -m 755 -d $out/bin
install -m 755 -d $out/share/doc/astyle
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6nfmyymbxma16zjrrvhdgx904cwbkss7-astyle-3.1
shrinking /nix/store/6nfmyymbxma16zjrrvhdgx904cwbkss7-astyle-3.1/bin/astyle
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6nfmyymbxma16zjrrvhdgx904cwbkss7-astyle-3.1/bin
patching script interpreter paths in /nix/store/6nfmyymbxma16zjrrvhdgx904cwbkss7-astyle-3.1
checking for references to /build in /nix/store/6nfmyymbxma16zjrrvhdgx904cwbkss7-astyle-3.1...
/nix/store/6nfmyymbxma16zjrrvhdgx904cwbkss7-astyle-3.1
```
