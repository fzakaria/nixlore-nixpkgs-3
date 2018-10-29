From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upower: 0.99.7 -> 0.99.9, lock down service
Date: Mon, 29 Oct 2018 13:37:19 +0000
Message-ID: <49395.c433912410@nixpkgs.nixlore.dev>
In-Reply-To: <49395@nixpkgs.nixlore.dev>
References: <49395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49395#issuecomment-433912410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49395&attempt_id=684ea545-57ca-445a-b5dd-fca074eb948a)

Attempted: upower

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sa36wlyjnbcd77ff2a568nk64sawgr0m-upower-0.99.9
shrinking /nix/store/sa36wlyjnbcd77ff2a568nk64sawgr0m-upower-0.99.9/libexec/upowerd
shrinking /nix/store/sa36wlyjnbcd77ff2a568nk64sawgr0m-upower-0.99.9/bin/upower
shrinking /nix/store/sa36wlyjnbcd77ff2a568nk64sawgr0m-upower-0.99.9/lib/libupower-glib.so.3.0.1
gzipping man pages under /nix/store/sa36wlyjnbcd77ff2a568nk64sawgr0m-upower-0.99.9/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sa36wlyjnbcd77ff2a568nk64sawgr0m-upower-0.99.9/lib  /nix/store/sa36wlyjnbcd77ff2a568nk64sawgr0m-upower-0.99.9/libexec  /nix/store/sa36wlyjnbcd77ff2a568nk64sawgr0m-upower-0.99.9/bin
patching script interpreter paths in /nix/store/sa36wlyjnbcd77ff2a568nk64sawgr0m-upower-0.99.9
checking for references to /build in /nix/store/sa36wlyjnbcd77ff2a568nk64sawgr0m-upower-0.99.9...
```
