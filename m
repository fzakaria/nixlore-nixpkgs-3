From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] db dependees: fix regression from introducing multiple outputs
Date: Tue, 22 May 2018 01:37:00 +0000
Message-ID: <40906.c390835243@nixpkgs.nixlore.dev>
In-Reply-To: <40906@nixpkgs.nixlore.dev>
References: <40906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40906#issuecomment-390835243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40906&attempt_id=fb55923c-da6b-41d4-89fe-56115e998954)

Attempted: aprutil, heimdal, librdf_raptor2, librdf_rasqal, librdf_redland

Partial log (click to expand)
```
shrinking /nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0/sbin/kfd
shrinking /nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0/sbin/kimpersonate
shrinking /nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0/sbin/kpasswdd
gzipping man pages under /nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0/share/man/
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0/lib  /nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0/bin  /nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0/sbin
patching script interpreter paths in /nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0
/nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0/bin/krb5-config: interpreter directive changed from "/bin/sh" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0...
moving /nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0/sbin/* to /nix/store/6p63b0s5r574zprc2lqf0wnj79r8qpi1-heimdal-7.5.0/bin
```
