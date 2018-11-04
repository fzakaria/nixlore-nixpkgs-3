From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: fix crash on startup with nvidia drivers
Date: Sun, 04 Nov 2018 12:46:27 +0000
Message-ID: <48047.c435666696@nixpkgs.nixlore.dev>
In-Reply-To: <48047@nixpkgs.nixlore.dev>
References: <48047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48047#issuecomment-435666696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48047&attempt_id=324e02ab-7944-477b-96e1-9b34b1e6f278)

Attempted: gnome3.mutter

Partial log (click to expand)
```
shrinking /nix/store/z5z2n1v0z1dy16mw7fzmfxzh48vd454n-mutter-3.28.3/lib/mutter/libmutter-cogl-path-2.so
shrinking /nix/store/z5z2n1v0z1dy16mw7fzmfxzh48vd454n-mutter-3.28.3/lib/libmutter-2.so.0.0.0
shrinking /nix/store/z5z2n1v0z1dy16mw7fzmfxzh48vd454n-mutter-3.28.3/libexec/mutter-restart-helper
shrinking /nix/store/z5z2n1v0z1dy16mw7fzmfxzh48vd454n-mutter-3.28.3/bin/.mutter-wrapped
gzipping man pages under /nix/store/z5z2n1v0z1dy16mw7fzmfxzh48vd454n-mutter-3.28.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z5z2n1v0z1dy16mw7fzmfxzh48vd454n-mutter-3.28.3/lib  /nix/store/z5z2n1v0z1dy16mw7fzmfxzh48vd454n-mutter-3.28.3/libexec  /nix/store/z5z2n1v0z1dy16mw7fzmfxzh48vd454n-mutter-3.28.3/bin
patching script interpreter paths in /nix/store/z5z2n1v0z1dy16mw7fzmfxzh48vd454n-mutter-3.28.3
checking for references to /build in /nix/store/z5z2n1v0z1dy16mw7fzmfxzh48vd454n-mutter-3.28.3...
/nix/store/z5z2n1v0z1dy16mw7fzmfxzh48vd454n-mutter-3.28.3
```
