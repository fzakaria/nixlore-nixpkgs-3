From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.6.3 -> 2.6.4
Date: Sun, 14 Oct 2018 00:03:02 +0000
Message-ID: <48345.c429585268@nixpkgs.nixlore.dev>
In-Reply-To: <48345@nixpkgs.nixlore.dev>
References: <48345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48345#issuecomment-429585268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48345&attempt_id=6ae2ddb3-5aac-4707-9bbc-f4c5ac3d4152)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/sskls4dmxqnl3lyjwnkzk10r639h898r-wireshark-qt-2.6.4/lib/wireshark/extcap/randpktdump
shrinking /nix/store/sskls4dmxqnl3lyjwnkzk10r639h898r-wireshark-qt-2.6.4/lib/wireshark/extcap/sshdump
shrinking /nix/store/sskls4dmxqnl3lyjwnkzk10r639h898r-wireshark-qt-2.6.4/lib/libwscodecs.so.2.0.0
shrinking /nix/store/sskls4dmxqnl3lyjwnkzk10r639h898r-wireshark-qt-2.6.4/lib/libwiretap.so.8.0.4
gzipping man pages under /nix/store/sskls4dmxqnl3lyjwnkzk10r639h898r-wireshark-qt-2.6.4/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sskls4dmxqnl3lyjwnkzk10r639h898r-wireshark-qt-2.6.4/lib  /nix/store/sskls4dmxqnl3lyjwnkzk10r639h898r-wireshark-qt-2.6.4/bin
patching script interpreter paths in /nix/store/sskls4dmxqnl3lyjwnkzk10r639h898r-wireshark-qt-2.6.4
checking for references to /build in /nix/store/sskls4dmxqnl3lyjwnkzk10r639h898r-wireshark-qt-2.6.4...
postPatchMkspecs
```
