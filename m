From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gdm: fix session chooser (backport to 18.03)
Date: Sun, 05 Aug 2018 14:33:51 +0000
Message-ID: <44449.c410524192@nixpkgs.nixlore.dev>
In-Reply-To: <44449@nixpkgs.nixlore.dev>
References: <44449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44449#issuecomment-410524192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44449&attempt_id=b7b68834-2f1f-4149-bace-a3b393af2ff3)

Attempted: gnome3.gdm, gnome3.gnome-shell

Partial log (click to expand)
```
shrinking /nix/store/q652ilv255jzph23n6nybk0zfzgzfmkv-gnome-shell-3.26.2/lib/gnome-shell/libst-1.0.so
shrinking /nix/store/q652ilv255jzph23n6nybk0zfzgzfmkv-gnome-shell-3.26.2/lib/gnome-shell/libgvc.so
shrinking /nix/store/q652ilv255jzph23n6nybk0zfzgzfmkv-gnome-shell-3.26.2/lib/mozilla/plugins/libgnome-shell-browser-plugin.so
gzipping man pages under /nix/store/q652ilv255jzph23n6nybk0zfzgzfmkv-gnome-shell-3.26.2/share/man/
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q652ilv255jzph23n6nybk0zfzgzfmkv-gnome-shell-3.26.2/lib  /nix/store/q652ilv255jzph23n6nybk0zfzgzfmkv-gnome-shell-3.26.2/libexec  /nix/store/q652ilv255jzph23n6nybk0zfzgzfmkv-gnome-shell-3.26.2/bin
patching script interpreter paths in /nix/store/q652ilv255jzph23n6nybk0zfzgzfmkv-gnome-shell-3.26.2
checking for references to /build in /nix/store/q652ilv255jzph23n6nybk0zfzgzfmkv-gnome-shell-3.26.2...
/nix/store/ckksdr839kda7fdzlvl156vkg2a9z1ba-gdm-3.26.2.1
/nix/store/q652ilv255jzph23n6nybk0zfzgzfmkv-gnome-shell-3.26.2
```
