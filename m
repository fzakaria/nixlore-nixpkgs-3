From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigil: 0.9.9 -> 0.9.10
Date: Wed, 08 Aug 2018 08:42:40 +0000
Message-ID: <44686.c411332703@nixpkgs.nixlore.dev>
In-Reply-To: <44686@nixpkgs.nixlore.dev>
References: <44686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44686#issuecomment-411332703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44686&attempt_id=9f97a2f6-3876-48a4-865c-46bc3b40d422)

Attempted: sigil

Partial log (click to expand)
```
make[2]: *** [Makefile:45: sub-src-make_first] Error 2
make[2]: Leaving directory '/build/qttools-everywhere-src-5.11.1/src/designer'
make[1]: *** [Makefile:103: sub-designer-make_first] Error 2
make[1]: Leaving directory '/build/qttools-everywhere-src-5.11.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/1fdhzvm1188f2sckjhwwiw6kiwm3ppi7-qttools-5.11.1.drv' failed with exit code 2
do not know how to unpack source archive /nix/store/i6srhibrvs968jx2vbkkpry587xgqcs6-source
builder for '/nix/store/d0hl8al32jn5zf33r29dc7hhcr5mhr5a-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 1
cannot build derivation '/nix/store/lfa5dajswy9hd62f10qr6j8abw1afmk6-sigil-0.9.10.drv': 2 dependencies couldn't be built
error: build of '/nix/store/lfa5dajswy9hd62f10qr6j8abw1afmk6-sigil-0.9.10.drv' failed
```
