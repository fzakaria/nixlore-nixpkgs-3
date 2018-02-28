From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.3.4 -> 1.5.0
Date: Wed, 28 Feb 2018 08:22:10 +0000
Message-ID: <35935.c369157061@nixpkgs.nixlore.dev>
In-Reply-To: <35935@nixpkgs.nixlore.dev>
References: <35935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35935#issuecomment-369157061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35935&attempt_id=e9d2fb14-b961-498f-9120-de3b54bd1a30)

Partial log (click to expand)
```
shrinking /nix/store/livg0fi2yyazmrqjpx9k4vilcyihjdsi-opendht-1.5.0/bin/dhtscanner
shrinking /nix/store/livg0fi2yyazmrqjpx9k4vilcyihjdsi-opendht-1.5.0/bin/dhtchat
shrinking /nix/store/livg0fi2yyazmrqjpx9k4vilcyihjdsi-opendht-1.5.0/bin/dhtnode
shrinking /nix/store/livg0fi2yyazmrqjpx9k4vilcyihjdsi-opendht-1.5.0/lib/libopendht.so.0.0.0
gzipping man pages under /nix/store/livg0fi2yyazmrqjpx9k4vilcyihjdsi-opendht-1.5.0/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/livg0fi2yyazmrqjpx9k4vilcyihjdsi-opendht-1.5.0/lib  /nix/store/livg0fi2yyazmrqjpx9k4vilcyihjdsi-opendht-1.5.0/bin
patching script interpreter paths in /nix/store/livg0fi2yyazmrqjpx9k4vilcyihjdsi-opendht-1.5.0
checking for references to /build in /nix/store/livg0fi2yyazmrqjpx9k4vilcyihjdsi-opendht-1.5.0...
/nix/store/livg0fi2yyazmrqjpx9k4vilcyihjdsi-opendht-1.5.0
```
