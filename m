From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 18.01.00 -> 18.02.00
Date: Wed, 14 Mar 2018 16:37:25 +0000
Message-ID: <36993.c373089180@nixpkgs.nixlore.dev>
In-Reply-To: <36993@nixpkgs.nixlore.dev>
References: <36993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36993#issuecomment-373089180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36993&attempt_id=d2cdeb20-a9d8-4a8e-b962-bd5719e6ba0d)

Attempted: fwts

Partial log (click to expand)
```
shrinking /nix/store/crwgi7517lb2f7b0dag5nnyvqcdr8iw3-fwts-18.02.00/bin/kernelscan
shrinking /nix/store/crwgi7517lb2f7b0dag5nnyvqcdr8iw3-fwts-18.02.00/lib/fwts/libfwtsacpica.so.1.0.0
shrinking /nix/store/crwgi7517lb2f7b0dag5nnyvqcdr8iw3-fwts-18.02.00/lib/fwts/libfwtsiasl.so.1.0.0
shrinking /nix/store/crwgi7517lb2f7b0dag5nnyvqcdr8iw3-fwts-18.02.00/lib/fwts/libfwts.so.1.0.0
gzipping man pages under /nix/store/crwgi7517lb2f7b0dag5nnyvqcdr8iw3-fwts-18.02.00/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/crwgi7517lb2f7b0dag5nnyvqcdr8iw3-fwts-18.02.00/lib  /nix/store/crwgi7517lb2f7b0dag5nnyvqcdr8iw3-fwts-18.02.00/bin
patching script interpreter paths in /nix/store/crwgi7517lb2f7b0dag5nnyvqcdr8iw3-fwts-18.02.00
checking for references to /build in /nix/store/crwgi7517lb2f7b0dag5nnyvqcdr8iw3-fwts-18.02.00...
/nix/store/crwgi7517lb2f7b0dag5nnyvqcdr8iw3-fwts-18.02.00
```
