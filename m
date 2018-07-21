From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-gtk: 2.6.1 -> 2.6.2
Date: Sat, 21 Jul 2018 16:30:44 +0000
Message-ID: <43904.c406808078@nixpkgs.nixlore.dev>
In-Reply-To: <43904@nixpkgs.nixlore.dev>
References: <43904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43904#issuecomment-406808078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43904&attempt_id=5b0ef2dc-9ccc-4960-89f6-b05433701a43)

Attempted: wireshark-gtk

Partial log (click to expand)
```
shrinking /nix/store/ak8n63r3a09mlzhi497bsr955m156hc7-wireshark-gtk-2.6.2/lib/wireshark/extcap/randpktdump
shrinking /nix/store/ak8n63r3a09mlzhi497bsr955m156hc7-wireshark-gtk-2.6.2/lib/wireshark/extcap/sshdump
shrinking /nix/store/ak8n63r3a09mlzhi497bsr955m156hc7-wireshark-gtk-2.6.2/lib/libwireshark.so.11.1.2
shrinking /nix/store/ak8n63r3a09mlzhi497bsr955m156hc7-wireshark-gtk-2.6.2/lib/libwscodecs.so.2.0.0
shrinking /nix/store/ak8n63r3a09mlzhi497bsr955m156hc7-wireshark-gtk-2.6.2/lib/libwiretap.so.8.0.2
gzipping man pages under /nix/store/ak8n63r3a09mlzhi497bsr955m156hc7-wireshark-gtk-2.6.2/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ak8n63r3a09mlzhi497bsr955m156hc7-wireshark-gtk-2.6.2/lib  /nix/store/ak8n63r3a09mlzhi497bsr955m156hc7-wireshark-gtk-2.6.2/bin
patching script interpreter paths in /nix/store/ak8n63r3a09mlzhi497bsr955m156hc7-wireshark-gtk-2.6.2
checking for references to /build in /nix/store/ak8n63r3a09mlzhi497bsr955m156hc7-wireshark-gtk-2.6.2...
```
