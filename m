From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt.pavucontrol-qt: fix build
Date: Wed, 20 Jun 2018 21:58:34 +0000
Message-ID: <42310.c398911158@nixpkgs.nixlore.dev>
In-Reply-To: <42310@nixpkgs.nixlore.dev>
References: <42310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42310#issuecomment-398911158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42310&attempt_id=ee55adaf-a971-4656-abb0-778e5cecaceb)

Attempted: lxqt.pavucontrol-qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/in6kvshvkz11vkvlaypr5shgwn9p15dr-pavucontrol-qt-0.4.0
shrinking /nix/store/in6kvshvkz11vkvlaypr5shgwn9p15dr-pavucontrol-qt-0.4.0/bin/pavucontrol-qt
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/in6kvshvkz11vkvlaypr5shgwn9p15dr-pavucontrol-qt-0.4.0/bin
patching script interpreter paths in /nix/store/in6kvshvkz11vkvlaypr5shgwn9p15dr-pavucontrol-qt-0.4.0
checking for references to /build in /nix/store/in6kvshvkz11vkvlaypr5shgwn9p15dr-pavucontrol-qt-0.4.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/in6kvshvkz11vkvlaypr5shgwn9p15dr-pavucontrol-qt-0.4.0
```
