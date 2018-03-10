From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] merge master into staging
Date: Sat, 10 Mar 2018 20:57:08 +0000
Message-ID: <36756.c372066039@nixpkgs.nixlore.dev>
In-Reply-To: <36756@nixpkgs.nixlore.dev>
References: <36756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36756#issuecomment-372066039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36756&attempt_id=f30523fb-289d-468c-a228-07d803a88a54)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fzs4hf0cz880mdmws3y4vbixnnj8bns4-gtk+3-3.22.28-dev
shrinking /nix/store/fzs4hf0cz880mdmws3y4vbixnnj8bns4-gtk+3-3.22.28-dev/bin/gtk-query-immodules-3.0
shrinking /nix/store/fzs4hf0cz880mdmws3y4vbixnnj8bns4-gtk+3-3.22.28-dev/bin/gtk-builder-tool
shrinking /nix/store/fzs4hf0cz880mdmws3y4vbixnnj8bns4-gtk+3-3.22.28-dev/bin/gtk-encode-symbolic-svg
shrinking /nix/store/fzs4hf0cz880mdmws3y4vbixnnj8bns4-gtk+3-3.22.28-dev/bin/gtk-query-settings
gzipping man pages under /nix/store/fzs4hf0cz880mdmws3y4vbixnnj8bns4-gtk+3-3.22.28-dev/share/man/
strip is /nix/store/y2z2g4n8dsv0isjq36cjn9ldp8h9z3gs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fzs4hf0cz880mdmws3y4vbixnnj8bns4-gtk+3-3.22.28-dev/lib  /nix/store/fzs4hf0cz880mdmws3y4vbixnnj8bns4-gtk+3-3.22.28-dev/bin 
patching script interpreter paths in /nix/store/fzs4hf0cz880mdmws3y4vbixnnj8bns4-gtk+3-3.22.28-dev
checking for references to /tmp/nix-build-gtk+3-3.22.28.drv-0 in /nix/store/fzs4hf0cz880mdmws3y4vbixnnj8bns4-gtk+3-3.22.28-dev...
```
