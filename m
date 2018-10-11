From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: 2.5.0 -> 2.7.0
Date: Thu, 11 Oct 2018 23:25:36 +0000
Message-ID: <48234.c429154534@nixpkgs.nixlore.dev>
In-Reply-To: <48234@nixpkgs.nixlore.dev>
References: <48234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48234#issuecomment-429154534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48234&attempt_id=065a2a41-e1b0-4532-99b0-0713e377c652)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/42yjqjn7b96f3dfbbgbvwhmhsnbwz582-keybase-gui-2.7.0-20180926133747.0d62c866fc
shrinking /nix/store/42yjqjn7b96f3dfbbgbvwhmhsnbwz582-keybase-gui-2.7.0-20180926133747.0d62c866fc/share/keybase/libnode.so
shrinking /nix/store/42yjqjn7b96f3dfbbgbvwhmhsnbwz582-keybase-gui-2.7.0-20180926133747.0d62c866fc/share/keybase/libffmpeg.so
shrinking /nix/store/42yjqjn7b96f3dfbbgbvwhmhsnbwz582-keybase-gui-2.7.0-20180926133747.0d62c866fc/share/keybase/Keybase
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/42yjqjn7b96f3dfbbgbvwhmhsnbwz582-keybase-gui-2.7.0-20180926133747.0d62c866fc/bin
patching script interpreter paths in /nix/store/42yjqjn7b96f3dfbbgbvwhmhsnbwz582-keybase-gui-2.7.0-20180926133747.0d62c866fc
/nix/store/42yjqjn7b96f3dfbbgbvwhmhsnbwz582-keybase-gui-2.7.0-20180926133747.0d62c866fc/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/42yjqjn7b96f3dfbbgbvwhmhsnbwz582-keybase-gui-2.7.0-20180926133747.0d62c866fc...
/nix/store/42yjqjn7b96f3dfbbgbvwhmhsnbwz582-keybase-gui-2.7.0-20180926133747.0d62c866fc
```
