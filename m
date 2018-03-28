From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-panel: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 10:14:13 +0000
Message-ID: <37982.c376835041@nixpkgs.nixlore.dev>
In-Reply-To: <37982@nixpkgs.nixlore.dev>
References: <37982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37982#issuecomment-376835041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37982&attempt_id=0860dce8-26d0-461a-bea3-2824486c47ed)

Attempted: mate.mate-panel

Partial log (click to expand)
```
shrinking /nix/store/4bish59hvyx7wgp90bf3q6f9ahsy2bnj-mate-panel-1.20.1/libexec/.wnck-applet-wrapped
shrinking /nix/store/4bish59hvyx7wgp90bf3q6f9ahsy2bnj-mate-panel-1.20.1/bin/.mate-panel-wrapped
shrinking /nix/store/4bish59hvyx7wgp90bf3q6f9ahsy2bnj-mate-panel-1.20.1/bin/.mate-panel-test-applets-wrapped
shrinking /nix/store/4bish59hvyx7wgp90bf3q6f9ahsy2bnj-mate-panel-1.20.1/bin/.mate-desktop-item-edit-wrapped
shrinking /nix/store/4bish59hvyx7wgp90bf3q6f9ahsy2bnj-mate-panel-1.20.1/lib/libmate-panel-applet-4.so.1.0.1
gzipping man pages under /nix/store/4bish59hvyx7wgp90bf3q6f9ahsy2bnj-mate-panel-1.20.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4bish59hvyx7wgp90bf3q6f9ahsy2bnj-mate-panel-1.20.1/lib  /nix/store/4bish59hvyx7wgp90bf3q6f9ahsy2bnj-mate-panel-1.20.1/libexec  /nix/store/4bish59hvyx7wgp90bf3q6f9ahsy2bnj-mate-panel-1.20.1/bin
patching script interpreter paths in /nix/store/4bish59hvyx7wgp90bf3q6f9ahsy2bnj-mate-panel-1.20.1
checking for references to /tmp/nix-build-mate-panel-1.20.1.drv-0 in /nix/store/4bish59hvyx7wgp90bf3q6f9ahsy2bnj-mate-panel-1.20.1...
```
