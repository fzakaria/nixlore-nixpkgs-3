From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keybinder3: 0.3.0 -> 0.3.2
Date: Thu, 22 Nov 2018 15:54:41 +0000
Message-ID: <50718.c441070041@nixpkgs.nixlore.dev>
In-Reply-To: <50718@nixpkgs.nixlore.dev>
References: <50718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50718#issuecomment-441070041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50718&attempt_id=59f6c356-eab3-4f27-ac22-e1b853921cab)

Attempted: keybinder3

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sxc320n14cr58zc08v2wskykzh6jhpwp-keybinder3-0.3.2
shrinking /nix/store/sxc320n14cr58zc08v2wskykzh6jhpwp-keybinder3-0.3.2/lib/libkeybinder-3.0.so.0.0.0
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sxc320n14cr58zc08v2wskykzh6jhpwp-keybinder3-0.3.2/lib
patching script interpreter paths in /nix/store/sxc320n14cr58zc08v2wskykzh6jhpwp-keybinder3-0.3.2
checking for references to /build in /nix/store/sxc320n14cr58zc08v2wskykzh6jhpwp-keybinder3-0.3.2...
/nix/store/sxc320n14cr58zc08v2wskykzh6jhpwp-keybinder3-0.3.2
```
