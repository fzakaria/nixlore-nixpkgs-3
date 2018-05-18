From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 0.1.1
Date: Fri, 18 May 2018 07:31:57 +0000
Message-ID: <36109.c390121041@nixpkgs.nixlore.dev>
In-Reply-To: <36109@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109#issuecomment-390121041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36109&attempt_id=128088c2-4889-4c2d-af7d-1110dc1c57cb)

Attempted: neovim-gtk

Partial log (click to expand)
```
shrinking /nix/store/6lyr6989i2mcc012cam6a6ssigwsqbiq-gtk+3-3.22.29-dev/bin/gtk-query-settings
shrinking /nix/store/6lyr6989i2mcc012cam6a6ssigwsqbiq-gtk+3-3.22.29-dev/bin/gtk-builder-tool
shrinking /nix/store/6lyr6989i2mcc012cam6a6ssigwsqbiq-gtk+3-3.22.29-dev/bin/gtk-query-immodules-3.0
gzipping man pages under /nix/store/6lyr6989i2mcc012cam6a6ssigwsqbiq-gtk+3-3.22.29-dev/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6lyr6989i2mcc012cam6a6ssigwsqbiq-gtk+3-3.22.29-dev/lib  /nix/store/6lyr6989i2mcc012cam6a6ssigwsqbiq-gtk+3-3.22.29-dev/bin
patching script interpreter paths in /nix/store/6lyr6989i2mcc012cam6a6ssigwsqbiq-gtk+3-3.22.29-dev
checking for references to /build in /nix/store/6lyr6989i2mcc012cam6a6ssigwsqbiq-gtk+3-3.22.29-dev...
cannot build derivation '/nix/store/8rg29xy3wil797raj9ib2rx15caarb0l-neovim-gtk-0.1.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8rg29xy3wil797raj9ib2rx15caarb0l-neovim-gtk-0.1.1.drv' failed
```
