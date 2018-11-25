From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Keybase software
Date: Sun, 25 Nov 2018 02:50:31 +0000
Message-ID: <51008.c441411198@nixpkgs.nixlore.dev>
In-Reply-To: <51008@nixpkgs.nixlore.dev>
References: <51008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51008#issuecomment-441411198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51008&attempt_id=eca31183-5a0e-4915-a97a-0aad7874909c)

Attempted: kbfs, keybase, keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bmab38bph1jqyxs0vkrz3qh2q3qm13hd-keybase-2.10.1-bin
shrinking /nix/store/bmab38bph1jqyxs0vkrz3qh2q3qm13hd-keybase-2.10.1-bin/bin/keybase
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bmab38bph1jqyxs0vkrz3qh2q3qm13hd-keybase-2.10.1-bin/bin
patching script interpreter paths in /nix/store/bmab38bph1jqyxs0vkrz3qh2q3qm13hd-keybase-2.10.1-bin
checking for references to /build in /nix/store/bmab38bph1jqyxs0vkrz3qh2q3qm13hd-keybase-2.10.1-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/fgw07rncb2zyjgbn9yd7jic0wy6pr9pz-kbfs-2.10.1-bin
/nix/store/bmab38bph1jqyxs0vkrz3qh2q3qm13hd-keybase-2.10.1-bin
/nix/store/c4635gcda0irr6df38jsa6maz1bm56z9-keybase-gui-2.11.0
```
