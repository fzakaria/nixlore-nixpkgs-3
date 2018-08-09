From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: 2.3.0 -> 2.5.0
Date: Thu, 09 Aug 2018 08:49:52 +0000
Message-ID: <44705.c411685395@nixpkgs.nixlore.dev>
In-Reply-To: <44705@nixpkgs.nixlore.dev>
References: <44705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44705#issuecomment-411685395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44705&attempt_id=109be68a-90a1-4e7c-91c2-7ef86ff31fd0)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pm7x0lxg4jgn9mm6iw2m5vzilhrz7al6-keybase-gui-2.5.0-20180807164805.0fda758997
shrinking /nix/store/pm7x0lxg4jgn9mm6iw2m5vzilhrz7al6-keybase-gui-2.5.0-20180807164805.0fda758997/share/keybase/Keybase
shrinking /nix/store/pm7x0lxg4jgn9mm6iw2m5vzilhrz7al6-keybase-gui-2.5.0-20180807164805.0fda758997/share/keybase/libnode.so
shrinking /nix/store/pm7x0lxg4jgn9mm6iw2m5vzilhrz7al6-keybase-gui-2.5.0-20180807164805.0fda758997/share/keybase/libffmpeg.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pm7x0lxg4jgn9mm6iw2m5vzilhrz7al6-keybase-gui-2.5.0-20180807164805.0fda758997/bin
patching script interpreter paths in /nix/store/pm7x0lxg4jgn9mm6iw2m5vzilhrz7al6-keybase-gui-2.5.0-20180807164805.0fda758997
/nix/store/pm7x0lxg4jgn9mm6iw2m5vzilhrz7al6-keybase-gui-2.5.0-20180807164805.0fda758997/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/pm7x0lxg4jgn9mm6iw2m5vzilhrz7al6-keybase-gui-2.5.0-20180807164805.0fda758997...
/nix/store/pm7x0lxg4jgn9mm6iw2m5vzilhrz7al6-keybase-gui-2.5.0-20180807164805.0fda758997
```
