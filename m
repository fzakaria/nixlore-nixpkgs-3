From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.6.2 -> 2.6.3
Date: Thu, 30 Aug 2018 17:07:51 +0000
Message-ID: <45796.c417394817@nixpkgs.nixlore.dev>
In-Reply-To: <45796@nixpkgs.nixlore.dev>
References: <45796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45796#issuecomment-417394817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45796&attempt_id=83b894a5-3338-4709-af02-9e93e7d40017)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/50g6qqs99pfzkjz361ksspvrimzg343x-wireshark-qt-2.6.3/bin/capinfos
shrinking /nix/store/50g6qqs99pfzkjz361ksspvrimzg343x-wireshark-qt-2.6.3/bin/idl2wrs
shrinking /nix/store/50g6qqs99pfzkjz361ksspvrimzg343x-wireshark-qt-2.6.3/bin/.wireshark-wrapped
shrinking /nix/store/50g6qqs99pfzkjz361ksspvrimzg343x-wireshark-qt-2.6.3/bin/rawshark
gzipping man pages under /nix/store/50g6qqs99pfzkjz361ksspvrimzg343x-wireshark-qt-2.6.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/50g6qqs99pfzkjz361ksspvrimzg343x-wireshark-qt-2.6.3/lib  /nix/store/50g6qqs99pfzkjz361ksspvrimzg343x-wireshark-qt-2.6.3/bin
patching script interpreter paths in /nix/store/50g6qqs99pfzkjz361ksspvrimzg343x-wireshark-qt-2.6.3
checking for references to /build in /nix/store/50g6qqs99pfzkjz361ksspvrimzg343x-wireshark-qt-2.6.3...
postPatchMkspecs
```
