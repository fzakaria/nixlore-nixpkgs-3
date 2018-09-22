From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: 5.2.3 -> 5.2.4
Date: Sat, 22 Sep 2018 16:52:22 +0000
Message-ID: <47126.c423757529@nixpkgs.nixlore.dev>
In-Reply-To: <47126@nixpkgs.nixlore.dev>
References: <47126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47126#issuecomment-423757529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47126&attempt_id=c20b04c0-e6f0-4f87-b6cd-cc5630b73d8f)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/08dn80339hkjiizi26yg24g6hhcc66z8-wireshark-qt-2.6.3/bin/sharkd
shrinking /nix/store/08dn80339hkjiizi26yg24g6hhcc66z8-wireshark-qt-2.6.3/bin/rawshark
shrinking /nix/store/08dn80339hkjiizi26yg24g6hhcc66z8-wireshark-qt-2.6.3/bin/tshark
gzipping man pages under /nix/store/08dn80339hkjiizi26yg24g6hhcc66z8-wireshark-qt-2.6.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/08dn80339hkjiizi26yg24g6hhcc66z8-wireshark-qt-2.6.3/lib  /nix/store/08dn80339hkjiizi26yg24g6hhcc66z8-wireshark-qt-2.6.3/bin
patching script interpreter paths in /nix/store/08dn80339hkjiizi26yg24g6hhcc66z8-wireshark-qt-2.6.3
checking for references to /build in /nix/store/08dn80339hkjiizi26yg24g6hhcc66z8-wireshark-qt-2.6.3...
postPatchMkspecs
/nix/store/08dn80339hkjiizi26yg24g6hhcc66z8-wireshark-qt-2.6.3
```
