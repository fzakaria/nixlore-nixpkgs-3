From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.6.3 -> 2.6.4
Date: Sun, 14 Oct 2018 00:01:17 +0000
Message-ID: <48345.c429585165@nixpkgs.nixlore.dev>
In-Reply-To: <48345@nixpkgs.nixlore.dev>
References: <48345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48345#issuecomment-429585165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48345&attempt_id=5b067209-e893-4dff-8eb4-14258250c345)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/naz1fbjb0xk3ngcqixp1jbbvhip8xqb4-wireshark-qt-2.6.4/bin/randpkt
shrinking /nix/store/naz1fbjb0xk3ngcqixp1jbbvhip8xqb4-wireshark-qt-2.6.4/bin/sharkd
shrinking /nix/store/naz1fbjb0xk3ngcqixp1jbbvhip8xqb4-wireshark-qt-2.6.4/bin/rawshark
shrinking /nix/store/naz1fbjb0xk3ngcqixp1jbbvhip8xqb4-wireshark-qt-2.6.4/bin/tshark
gzipping man pages under /nix/store/naz1fbjb0xk3ngcqixp1jbbvhip8xqb4-wireshark-qt-2.6.4/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/naz1fbjb0xk3ngcqixp1jbbvhip8xqb4-wireshark-qt-2.6.4/lib  /nix/store/naz1fbjb0xk3ngcqixp1jbbvhip8xqb4-wireshark-qt-2.6.4/bin
patching script interpreter paths in /nix/store/naz1fbjb0xk3ngcqixp1jbbvhip8xqb4-wireshark-qt-2.6.4
checking for references to /build in /nix/store/naz1fbjb0xk3ngcqixp1jbbvhip8xqb4-wireshark-qt-2.6.4...
postPatchMkspecs
```
