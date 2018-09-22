From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: 5.2.3 -> 5.2.4
Date: Sat, 22 Sep 2018 17:14:32 +0000
Message-ID: <47126.c423759175@nixpkgs.nixlore.dev>
In-Reply-To: <47126@nixpkgs.nixlore.dev>
References: <47126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47126#issuecomment-423759175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47126&attempt_id=b6877d0d-8c4f-43dd-8f9f-e5a73406bfe8)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/vwkn7kkr6c7f1bsqjyy18plgks925bdi-wireshark-qt-2.6.3/bin/tshark
shrinking /nix/store/vwkn7kkr6c7f1bsqjyy18plgks925bdi-wireshark-qt-2.6.3/bin/text2pcap
shrinking /nix/store/vwkn7kkr6c7f1bsqjyy18plgks925bdi-wireshark-qt-2.6.3/bin/editcap
shrinking /nix/store/vwkn7kkr6c7f1bsqjyy18plgks925bdi-wireshark-qt-2.6.3/bin/capinfos
gzipping man pages under /nix/store/vwkn7kkr6c7f1bsqjyy18plgks925bdi-wireshark-qt-2.6.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vwkn7kkr6c7f1bsqjyy18plgks925bdi-wireshark-qt-2.6.3/lib  /nix/store/vwkn7kkr6c7f1bsqjyy18plgks925bdi-wireshark-qt-2.6.3/bin
patching script interpreter paths in /nix/store/vwkn7kkr6c7f1bsqjyy18plgks925bdi-wireshark-qt-2.6.3
checking for references to /build in /nix/store/vwkn7kkr6c7f1bsqjyy18plgks925bdi-wireshark-qt-2.6.3...
postPatchMkspecs
```
