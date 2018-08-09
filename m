From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbfs: 2.1.1 -> 2.5.0
Date: Thu, 09 Aug 2018 08:28:26 +0000
Message-ID: <44697.c411679426@nixpkgs.nixlore.dev>
In-Reply-To: <44697@nixpkgs.nixlore.dev>
References: <44697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44697#issuecomment-411679426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44697&attempt_id=d343bad3-6856-46af-8d4e-1f3c6b77e91e)

Attempted: kbfs

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2cmc44ravmi1nlap3h495g3yhj9imgdd-kbfs-2.5.0-bin
shrinking /nix/store/2cmc44ravmi1nlap3h495g3yhj9imgdd-kbfs-2.5.0-bin/bin/git-remote-keybase
shrinking /nix/store/2cmc44ravmi1nlap3h495g3yhj9imgdd-kbfs-2.5.0-bin/bin/kbfsfuse
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2cmc44ravmi1nlap3h495g3yhj9imgdd-kbfs-2.5.0-bin/bin
patching script interpreter paths in /nix/store/2cmc44ravmi1nlap3h495g3yhj9imgdd-kbfs-2.5.0-bin
checking for references to /build in /nix/store/2cmc44ravmi1nlap3h495g3yhj9imgdd-kbfs-2.5.0-bin...
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/2cmc44ravmi1nlap3h495g3yhj9imgdd-kbfs-2.5.0-bin
```
