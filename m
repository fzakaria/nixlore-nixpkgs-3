From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-applets: 1.20.2 -> 1.21.0
Date: Sun, 08 Jul 2018 05:33:45 +0000
Message-ID: <43176.c403263843@nixpkgs.nixlore.dev>
In-Reply-To: <43176@nixpkgs.nixlore.dev>
References: <43176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43176#issuecomment-403263843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43176&attempt_id=c77bbaa8-cb8d-40db-8803-3b1b2522f92e)

Attempted: mate.mate-applets

Partial log (click to expand)
```
shrinking /nix/store/h8jb72hqiicfxmqfz1bwsg7g13fzzizf-mate-applets-1.21.0/libexec/.battstat-applet-wrapped
shrinking /nix/store/h8jb72hqiicfxmqfz1bwsg7g13fzzizf-mate-applets-1.21.0/libexec/.accessx-status-applet-wrapped
shrinking /nix/store/h8jb72hqiicfxmqfz1bwsg7g13fzzizf-mate-applets-1.21.0/libexec/.mate-cpufreq-applet-wrapped
shrinking /nix/store/h8jb72hqiicfxmqfz1bwsg7g13fzzizf-mate-applets-1.21.0/libexec/.timer-applet-wrapped
gzipping man pages under /nix/store/h8jb72hqiicfxmqfz1bwsg7g13fzzizf-mate-applets-1.21.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h8jb72hqiicfxmqfz1bwsg7g13fzzizf-mate-applets-1.21.0/libexec  /nix/store/h8jb72hqiicfxmqfz1bwsg7g13fzzizf-mate-applets-1.21.0/bin
patching script interpreter paths in /nix/store/h8jb72hqiicfxmqfz1bwsg7g13fzzizf-mate-applets-1.21.0
checking for references to /build in /nix/store/h8jb72hqiicfxmqfz1bwsg7g13fzzizf-mate-applets-1.21.0...
/nix/store/h8jb72hqiicfxmqfz1bwsg7g13fzzizf-mate-applets-1.21.0
```
