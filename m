From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: last major updates before branch off
Date: Mon, 13 Aug 2018 13:17:08 +0000
Message-ID: <44973.c412514354@nixpkgs.nixlore.dev>
In-Reply-To: <44973@nixpkgs.nixlore.dev>
References: <44973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44973#issuecomment-412514354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44973&attempt_id=88aba6b1-4f7f-4052-845a-7c15b8da7f03)

Attempted: python, xcbuild

Partial log (click to expand)
```
strip is /nix/store/ibqlkz3g28vg3xzdjdvzdll722xc0ps9-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c1sazm94nxh231976w6l96w8iby1nb51-xcbuild-0.1.2-pre/lib  /nix/store/c1sazm94nxh231976w6l96w8iby1nb51-xcbuild-0.1.2-pre/bin
patching script interpreter paths in /nix/store/c1sazm94nxh231976w6l96w8iby1nb51-xcbuild-0.1.2-pre
checking for references to /build in /nix/store/c1sazm94nxh231976w6l96w8iby1nb51-xcbuild-0.1.2-pre...
building '/nix/store/1a68xz0xv3fpghffw8gs6nyc72g3zw31-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/9510nxmjqcvbrqknsxlqwmn72jw99nkq-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/9510nxmjqcvbrqknsxlqwmn72jw99nkq-xcodebuild-0.1.2-pre
checking for references to /build in /nix/store/9510nxmjqcvbrqknsxlqwmn72jw99nkq-xcodebuild-0.1.2-pre...
/nix/store/kmwg6fvb9x1vbc2mcd4zjry1ps7n5j22-python-2.7.15
/nix/store/9510nxmjqcvbrqknsxlqwmn72jw99nkq-xcodebuild-0.1.2-pre
```
