From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 24 Feb 2018 05:28:51 +0000
Message-ID: <33459.c368201787@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#issuecomment-368201787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33459&attempt_id=8b7a63ae-7343-4a93-81ff-d8652eca8799)

Partial log (click to expand)
```
shrinking /nix/store/6lkpvfn8n6hvbkh8cvn7xkrv68kn49a4-glib-networking-2.54.1/libexec/glib-pacrunner
shrinking /nix/store/6lkpvfn8n6hvbkh8cvn7xkrv68kn49a4-glib-networking-2.54.1/lib/gio/modules/libgiognomeproxy.so
shrinking /nix/store/6lkpvfn8n6hvbkh8cvn7xkrv68kn49a4-glib-networking-2.54.1/lib/gio/modules/libgiognutls.so
shrinking /nix/store/6lkpvfn8n6hvbkh8cvn7xkrv68kn49a4-glib-networking-2.54.1/lib/gio/modules/libgiolibproxy.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6lkpvfn8n6hvbkh8cvn7xkrv68kn49a4-glib-networking-2.54.1/lib  /nix/store/6lkpvfn8n6hvbkh8cvn7xkrv68kn49a4-glib-networking-2.54.1/libexec 
patching script interpreter paths in /nix/store/6lkpvfn8n6hvbkh8cvn7xkrv68kn49a4-glib-networking-2.54.1
checking for references to /tmp/nix-build-glib-networking-2.54.1.drv-0 in /nix/store/6lkpvfn8n6hvbkh8cvn7xkrv68kn49a4-glib-networking-2.54.1...
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
/nix/store/6lkpvfn8n6hvbkh8cvn7xkrv68kn49a4-glib-networking-2.54.1
```
