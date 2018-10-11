From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: 2.5.0 -> 2.7.0
Date: Thu, 11 Oct 2018 23:24:46 +0000
Message-ID: <48234.c429154369@nixpkgs.nixlore.dev>
In-Reply-To: <48234@nixpkgs.nixlore.dev>
References: <48234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48234#issuecomment-429154369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48234&attempt_id=4fc28c8a-4d40-4319-9126-735154ea082f)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/iyl2hyahw8njy8gqccq0y60c9bwm477w-keybase-gui-2.7.0-20180926133747.0d62c866fc
shrinking /nix/store/iyl2hyahw8njy8gqccq0y60c9bwm477w-keybase-gui-2.7.0-20180926133747.0d62c866fc/share/keybase/libnode.so
shrinking /nix/store/iyl2hyahw8njy8gqccq0y60c9bwm477w-keybase-gui-2.7.0-20180926133747.0d62c866fc/share/keybase/libffmpeg.so
shrinking /nix/store/iyl2hyahw8njy8gqccq0y60c9bwm477w-keybase-gui-2.7.0-20180926133747.0d62c866fc/share/keybase/Keybase
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iyl2hyahw8njy8gqccq0y60c9bwm477w-keybase-gui-2.7.0-20180926133747.0d62c866fc/bin
patching script interpreter paths in /nix/store/iyl2hyahw8njy8gqccq0y60c9bwm477w-keybase-gui-2.7.0-20180926133747.0d62c866fc
/nix/store/iyl2hyahw8njy8gqccq0y60c9bwm477w-keybase-gui-2.7.0-20180926133747.0d62c866fc/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/iyl2hyahw8njy8gqccq0y60c9bwm477w-keybase-gui-2.7.0-20180926133747.0d62c866fc...
/nix/store/iyl2hyahw8njy8gqccq0y60c9bwm477w-keybase-gui-2.7.0-20180926133747.0d62c866fc
```
