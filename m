From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: 1.0.44 -> 2.3.0
Date: Sat, 30 Jun 2018 19:02:15 +0000
Message-ID: <42733.c401560011@nixpkgs.nixlore.dev>
In-Reply-To: <42733@nixpkgs.nixlore.dev>
References: <42733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42733#issuecomment-401560011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42733&attempt_id=9d1859aa-d7f1-4936-8402-aadc1e8b975d)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/28c2ppi2m0rmkrbhgik3a8m0xhpsna7g-keybase-gui-2.3.0-20180627160031.8e0438e6fb
shrinking /nix/store/28c2ppi2m0rmkrbhgik3a8m0xhpsna7g-keybase-gui-2.3.0-20180627160031.8e0438e6fb/share/keybase/Keybase
shrinking /nix/store/28c2ppi2m0rmkrbhgik3a8m0xhpsna7g-keybase-gui-2.3.0-20180627160031.8e0438e6fb/share/keybase/libnode.so
shrinking /nix/store/28c2ppi2m0rmkrbhgik3a8m0xhpsna7g-keybase-gui-2.3.0-20180627160031.8e0438e6fb/share/keybase/libffmpeg.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/28c2ppi2m0rmkrbhgik3a8m0xhpsna7g-keybase-gui-2.3.0-20180627160031.8e0438e6fb/bin
patching script interpreter paths in /nix/store/28c2ppi2m0rmkrbhgik3a8m0xhpsna7g-keybase-gui-2.3.0-20180627160031.8e0438e6fb
/nix/store/28c2ppi2m0rmkrbhgik3a8m0xhpsna7g-keybase-gui-2.3.0-20180627160031.8e0438e6fb/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/28c2ppi2m0rmkrbhgik3a8m0xhpsna7g-keybase-gui-2.3.0-20180627160031.8e0438e6fb...
/nix/store/28c2ppi2m0rmkrbhgik3a8m0xhpsna7g-keybase-gui-2.3.0-20180627160031.8e0438e6fb
```
