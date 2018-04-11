From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqrencode: 3.4.4 -> 4.0.0
Date: Wed, 11 Apr 2018 00:17:59 +0000
Message-ID: <38711.c380287045@nixpkgs.nixlore.dev>
In-Reply-To: <38711@nixpkgs.nixlore.dev>
References: <38711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38711#issuecomment-380287045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38711&attempt_id=82327669-3c32-47cc-8aa5-9560e5f668e8)

Attempted: libqrencode

Partial log (click to expand)
```
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/mkdir -p '/nix/store/15gl4s34iw6nb2fam0c57cwc826k50iv-libqrencode-4.0.0/lib/pkgconfig'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 libqrencode.pc '/nix/store/15gl4s34iw6nb2fam0c57cwc826k50iv-libqrencode-4.0.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libqrencode-4.0.0.drv-0/qrencode-4.0.0'
make[1]: Leaving directory '/private/tmp/nix-build-libqrencode-4.0.0.drv-0/qrencode-4.0.0'
post-installation fixup
gzipping man pages under /nix/store/15gl4s34iw6nb2fam0c57cwc826k50iv-libqrencode-4.0.0/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/15gl4s34iw6nb2fam0c57cwc826k50iv-libqrencode-4.0.0/lib  /nix/store/15gl4s34iw6nb2fam0c57cwc826k50iv-libqrencode-4.0.0/bin
patching script interpreter paths in /nix/store/15gl4s34iw6nb2fam0c57cwc826k50iv-libqrencode-4.0.0
/nix/store/15gl4s34iw6nb2fam0c57cwc826k50iv-libqrencode-4.0.0
```
