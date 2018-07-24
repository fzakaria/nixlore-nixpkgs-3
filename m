From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polish keyboard layout is not working under Gnome out of the blue
Date: Tue, 24 Jul 2018 02:51:34 +0000
Message-ID: <42987.c407263620@nixpkgs.nixlore.dev>
In-Reply-To: <42987@nixpkgs.nixlore.dev>
References: <42987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42987#issuecomment-407263620
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Jul 23 19:48:38 spinlock.dpc.pw org.gnome.Shell.desktop[2163]: #7 0x7ffe98473b90 I   resource:///org/gnome/gjs/modules/signals.js:128 (0x7f9d502d0f78 @ 386)
Jul 23 19:48:38 spinlock.dpc.pw org.gnome.Shell.desktop[2163]: #8 0x7ffe98473c40 b   resource:///org/gnome/shell/ui/tweener.js:207 (0x7f9d502d05e8 @ 159)
Jul 23 19:48:38 spinlock.dpc.pw org.gnome.Shell.desktop[2163]: #9 0x7ffe98473cb0 I   resource:///org/gnome/gjs/modules/_legacy.js:82 (0x7f9d502b5de0 @ 71)
Jul 23 19:48:38 spinlock.dpc.pw org.gnome.Shell.desktop[2163]: #10 0x7ffe98473cb0 I   resource:///org/gnome/shell/ui/tweener.js:182 (0x7f9d502d0560 @ 15)
Jul 23 19:48:45 spinlock.dpc.pw /nix/store/adbikl92im12ypjbqb3axx2sbx5z6bjn-gdm-3.28.2/libexec/gdm-x-session[2046]: syntax error: line 500 of pl
Jul 23 19:48:45 spinlock.dpc.pw /nix/store/adbikl92im12ypjbqb3axx2sbx5z6bjn-gdm-3.28.2/libexec/gdm-x-session[2046]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Jul 23 19:48:45 spinlock.dpc.pw /nix/store/adbikl92im12ypjbqb3axx2sbx5z6bjn-gdm-3.28.2/libexec/gdm-x-session[2046]: > Error:            Error interpreting include file "pl"
Jul 23 19:48:45 spinlock.dpc.pw /nix/store/adbikl92im12ypjbqb3axx2sbx5z6bjn-gdm-3.28.2/libexec/gdm-x-session[2046]: >                   Exiting
Jul 23 19:48:45 spinlock.dpc.pw /nix/store/adbikl92im12ypjbqb3axx2sbx5z6bjn-gdm-3.28.2/libexec/gdm-x-session[2046]: >                   Abandoning symbols file "default"
Jul 23 19:48:45 spinlock.dpc.pw /nix/store/adbikl92im12ypjbqb3axx2sbx5z6bjn-gdm-3.28.2/libexec/gdm-x-session[2046]: Errors from xkbcomp are not fatal to the X server
Jul 23 19:48:45 spinlock.dpc.pw /nix/store/adbikl92im12ypjbqb3axx2sbx5z6bjn-gdm-3.28.2/libexec/gdm-x-session[2046]: (EE) Error loading keymap /tmp/server-0.xkm
```

Doesn't work again.
