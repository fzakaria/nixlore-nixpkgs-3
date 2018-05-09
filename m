From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] wireshark: run binary from nix-shell
Date: Wed, 09 May 2018 06:25:02 +0000
Message-ID: <40204.c387633327@nixpkgs.nixlore.dev>
In-Reply-To: <40204@nixpkgs.nixlore.dev>
References: <40204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40204#issuecomment-387633327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40204&attempt_id=b1de0c76-57fa-41d6-8e31-3adef83ddd5a)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/pvkjyshfz37zs88id23s4yvzwma3hr7d-wireshark-qt-2.4.6/bin/tfshark
shrinking /nix/store/pvkjyshfz37zs88id23s4yvzwma3hr7d-wireshark-qt-2.4.6/bin/tshark
shrinking /nix/store/pvkjyshfz37zs88id23s4yvzwma3hr7d-wireshark-qt-2.4.6/bin/wireshark
gzipping man pages under /nix/store/pvkjyshfz37zs88id23s4yvzwma3hr7d-wireshark-qt-2.4.6/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvkjyshfz37zs88id23s4yvzwma3hr7d-wireshark-qt-2.4.6/lib  /nix/store/pvkjyshfz37zs88id23s4yvzwma3hr7d-wireshark-qt-2.4.6/bin
patching script interpreter paths in /nix/store/pvkjyshfz37zs88id23s4yvzwma3hr7d-wireshark-qt-2.4.6
checking for references to /build in /nix/store/pvkjyshfz37zs88id23s4yvzwma3hr7d-wireshark-qt-2.4.6...
postPatchMkspecs
/nix/store/pvkjyshfz37zs88id23s4yvzwma3hr7d-wireshark-qt-2.4.6
```
