From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqrencode: 3.4.4 -> 4.0.0
Date: Tue, 27 Feb 2018 05:59:50 +0000
Message-ID: <35800.c368757072@nixpkgs.nixlore.dev>
In-Reply-To: <35800@nixpkgs.nixlore.dev>
References: <35800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35800#issuecomment-368757072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35800&attempt_id=542d9f2a-af65-401a-a140-c98c6657dcc6)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/q91iw13d1q8khikcd9a9q89cz28w2iid-libqrencode-4.0.0/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 libqrencode.pc '/nix/store/q91iw13d1q8khikcd9a9q89cz28w2iid-libqrencode-4.0.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libqrencode-4.0.0.drv-0/qrencode-4.0.0'
make[1]: Leaving directory '/private/tmp/nix-build-libqrencode-4.0.0.drv-0/qrencode-4.0.0'
post-installation fixup
gzipping man pages under /nix/store/q91iw13d1q8khikcd9a9q89cz28w2iid-libqrencode-4.0.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q91iw13d1q8khikcd9a9q89cz28w2iid-libqrencode-4.0.0/lib  /nix/store/q91iw13d1q8khikcd9a9q89cz28w2iid-libqrencode-4.0.0/bin
patching script interpreter paths in /nix/store/q91iw13d1q8khikcd9a9q89cz28w2iid-libqrencode-4.0.0
/nix/store/q91iw13d1q8khikcd9a9q89cz28w2iid-libqrencode-4.0.0
```
