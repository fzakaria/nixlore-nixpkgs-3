From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] padthv1: 0.9.2 -> 0.9.3
Date: Mon, 19 Nov 2018 02:42:26 +0000
Message-ID: <50662.c439755263@nixpkgs.nixlore.dev>
In-Reply-To: <50662@nixpkgs.nixlore.dev>
References: <50662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50662#issuecomment-439755263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50662&attempt_id=657daeab-da33-482b-b861-717cc75d3c90)

Attempted: padthv1

Partial log (click to expand)
```
shrinking /nix/store/9ivwjzkcf8kmnla82wscp25nk3xlcrm1-padthv1-0.9.3/lib/lv2/padthv1.lv2/padthv1.so
shrinking /nix/store/9ivwjzkcf8kmnla82wscp25nk3xlcrm1-padthv1-0.9.3/lib/libpadthv1_ui.so.0.9.3
shrinking /nix/store/9ivwjzkcf8kmnla82wscp25nk3xlcrm1-padthv1-0.9.3/lib/libpadthv1.so.0.9.3
gzipping man pages under /nix/store/9ivwjzkcf8kmnla82wscp25nk3xlcrm1-padthv1-0.9.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ivwjzkcf8kmnla82wscp25nk3xlcrm1-padthv1-0.9.3/lib  /nix/store/9ivwjzkcf8kmnla82wscp25nk3xlcrm1-padthv1-0.9.3/bin
patching script interpreter paths in /nix/store/9ivwjzkcf8kmnla82wscp25nk3xlcrm1-padthv1-0.9.3
checking for references to /build in /nix/store/9ivwjzkcf8kmnla82wscp25nk3xlcrm1-padthv1-0.9.3...
postPatchMkspecs
/nix/store/9ivwjzkcf8kmnla82wscp25nk3xlcrm1-padthv1-0.9.3
```
