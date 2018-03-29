From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo-gui: 17.12 -> 18.03.1
Date: Thu, 29 Mar 2018 21:53:25 +0000
Message-ID: <38074.c377384070@nixpkgs.nixlore.dev>
In-Reply-To: <38074@nixpkgs.nixlore.dev>
References: <38074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38074#issuecomment-377384070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38074&attempt_id=cbba7b5f-e5a2-44b5-8ba0-5a4dc32e1c05)

Attempted: mediainfo-gui

Partial log (click to expand)
```
make[2]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/phli9z42wc1qfwdixq1l22g791xdhszi-mediainfo-gui-18.03.1
shrinking /nix/store/phli9z42wc1qfwdixq1l22g791xdhszi-mediainfo-gui-18.03.1/bin/mediainfo-gui
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/phli9z42wc1qfwdixq1l22g791xdhszi-mediainfo-gui-18.03.1/bin
patching script interpreter paths in /nix/store/phli9z42wc1qfwdixq1l22g791xdhszi-mediainfo-gui-18.03.1
checking for references to /build in /nix/store/phli9z42wc1qfwdixq1l22g791xdhszi-mediainfo-gui-18.03.1...
/nix/store/phli9z42wc1qfwdixq1l22g791xdhszi-mediainfo-gui-18.03.1
```
