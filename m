From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 0.1.1
Date: Mon, 09 Apr 2018 10:11:19 +0000
Message-ID: <36109.c379702953@nixpkgs.nixlore.dev>
In-Reply-To: <36109@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109#issuecomment-379702953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36109&attempt_id=7d13155c-2c73-4552-974a-5c0a0fb3bc6f)

Attempted: neovim-gtk

Partial log (click to expand)
```

glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a94n63d7g8xvv5vy0g3kir02nmncp6w1-neovim-gtk-0.1.1
shrinking /nix/store/a94n63d7g8xvv5vy0g3kir02nmncp6w1-neovim-gtk-0.1.1/bin/nvim-gtk
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a94n63d7g8xvv5vy0g3kir02nmncp6w1-neovim-gtk-0.1.1/bin
patching script interpreter paths in /nix/store/a94n63d7g8xvv5vy0g3kir02nmncp6w1-neovim-gtk-0.1.1
checking for references to /tmp/nix-build-neovim-gtk-0.1.1.drv-0 in /nix/store/a94n63d7g8xvv5vy0g3kir02nmncp6w1-neovim-gtk-0.1.1...
/nix/store/a94n63d7g8xvv5vy0g3kir02nmncp6w1-neovim-gtk-0.1.1
```
