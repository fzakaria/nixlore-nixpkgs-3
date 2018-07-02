From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moka-icon-theme: 5.3.6 -> 5.4.0, faba-icon-theme: 2016-09-13 -> 4.3
Date: Mon, 02 Jul 2018 20:24:03 +0000
Message-ID: <42308.c401923044@nixpkgs.nixlore.dev>
In-Reply-To: <42308@nixpkgs.nixlore.dev>
References: <42308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42308#issuecomment-401923044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42308&attempt_id=6f00f469-2216-4cb6-b8a2-06e642e81324)

Attempted: faba-icon-theme, moka-icon-theme

Partial log (click to expand)
```
Installing subdir /build/source/Moka to /nix/store/w667b9xl6n4b28pba6x4q9qgg50w4y64-moka-icon-theme-5.4.0/share/icons/Moka
Running custom install script '/build/source/meson/post_install.py'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w667b9xl6n4b28pba6x4q9qgg50w4y64-moka-icon-theme-5.4.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w667b9xl6n4b28pba6x4q9qgg50w4y64-moka-icon-theme-5.4.0
checking for references to /build in /nix/store/w667b9xl6n4b28pba6x4q9qgg50w4y64-moka-icon-theme-5.4.0...
/nix/store/1v4jk9ahvzn5rykzdslhgw0xljj7ds5y-faba-icon-theme-4.3
/nix/store/w667b9xl6n4b28pba6x4q9qgg50w4y64-moka-icon-theme-5.4.0
```
