From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-gtk: 2.6.1 -> 2.6.2
Date: Sat, 21 Jul 2018 17:05:21 +0000
Message-ID: <43904.c406810127@nixpkgs.nixlore.dev>
In-Reply-To: <43904@nixpkgs.nixlore.dev>
References: <43904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43904#issuecomment-406810127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43904&attempt_id=03bfb05d-6dab-4326-a399-92047fdbe41e)

Attempted: wireshark-gtk

Partial log (click to expand)
```
shrinking /nix/store/1l87b1fq39z241qbv5flwxlr5mmzymwf-wireshark-gtk-2.6.2/bin/.captype-wrapped
shrinking /nix/store/1l87b1fq39z241qbv5flwxlr5mmzymwf-wireshark-gtk-2.6.2/bin/.editcap-wrapped
shrinking /nix/store/1l87b1fq39z241qbv5flwxlr5mmzymwf-wireshark-gtk-2.6.2/bin/.dumpcap-wrapped
shrinking /nix/store/1l87b1fq39z241qbv5flwxlr5mmzymwf-wireshark-gtk-2.6.2/bin/.idl2wrs-wrapped
gzipping man pages under /nix/store/1l87b1fq39z241qbv5flwxlr5mmzymwf-wireshark-gtk-2.6.2/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1l87b1fq39z241qbv5flwxlr5mmzymwf-wireshark-gtk-2.6.2/lib  /nix/store/1l87b1fq39z241qbv5flwxlr5mmzymwf-wireshark-gtk-2.6.2/bin
patching script interpreter paths in /nix/store/1l87b1fq39z241qbv5flwxlr5mmzymwf-wireshark-gtk-2.6.2
checking for references to /build in /nix/store/1l87b1fq39z241qbv5flwxlr5mmzymwf-wireshark-gtk-2.6.2...
/nix/store/1l87b1fq39z241qbv5flwxlr5mmzymwf-wireshark-gtk-2.6.2
```
