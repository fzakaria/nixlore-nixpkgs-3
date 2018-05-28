From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.4.6 -> 2.4.7
Date: Mon, 28 May 2018 15:11:39 +0000
Message-ID: <41175.c392551538@nixpkgs.nixlore.dev>
In-Reply-To: <41175@nixpkgs.nixlore.dev>
References: <41175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41175#issuecomment-392551538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41175&attempt_id=2eb190f3-6ec3-4b49-998b-a763597a8e76)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/i5llxqr08p1rfq419k9wi51hb01qx6rb-wireshark-qt-2.4.7/bin/tfshark
shrinking /nix/store/i5llxqr08p1rfq419k9wi51hb01qx6rb-wireshark-qt-2.4.7/bin/tshark
shrinking /nix/store/i5llxqr08p1rfq419k9wi51hb01qx6rb-wireshark-qt-2.4.7/bin/wireshark
gzipping man pages under /nix/store/i5llxqr08p1rfq419k9wi51hb01qx6rb-wireshark-qt-2.4.7/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i5llxqr08p1rfq419k9wi51hb01qx6rb-wireshark-qt-2.4.7/lib  /nix/store/i5llxqr08p1rfq419k9wi51hb01qx6rb-wireshark-qt-2.4.7/bin
patching script interpreter paths in /nix/store/i5llxqr08p1rfq419k9wi51hb01qx6rb-wireshark-qt-2.4.7
checking for references to /build in /nix/store/i5llxqr08p1rfq419k9wi51hb01qx6rb-wireshark-qt-2.4.7...
postPatchMkspecs
/nix/store/i5llxqr08p1rfq419k9wi51hb01qx6rb-wireshark-qt-2.4.7
```
