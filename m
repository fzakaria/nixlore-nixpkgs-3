From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-user-dirs: 0.16 -> 0.17
Date: Wed, 21 Mar 2018 13:05:20 +0000
Message-ID: <37560.c374929457@nixpkgs.nixlore.dev>
In-Reply-To: <37560@nixpkgs.nixlore.dev>
References: <37560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37560#issuecomment-374929457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37560&attempt_id=ebafa934-df1a-46cb-a220-8f6a0f8d989a)

Attempted: xdg-user-dirs

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v0wm6k6ypwqfz0qhzcia41m55mp98cf8-xdg-user-dirs-0.17
shrinking /nix/store/v0wm6k6ypwqfz0qhzcia41m55mp98cf8-xdg-user-dirs-0.17/bin/.xdg-user-dirs-update-wrapped
gzipping man pages under /nix/store/v0wm6k6ypwqfz0qhzcia41m55mp98cf8-xdg-user-dirs-0.17/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v0wm6k6ypwqfz0qhzcia41m55mp98cf8-xdg-user-dirs-0.17/bin
patching script interpreter paths in /nix/store/v0wm6k6ypwqfz0qhzcia41m55mp98cf8-xdg-user-dirs-0.17
/nix/store/v0wm6k6ypwqfz0qhzcia41m55mp98cf8-xdg-user-dirs-0.17/bin/xdg-user-dir: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/v0wm6k6ypwqfz0qhzcia41m55mp98cf8-xdg-user-dirs-0.17...
/nix/store/v0wm6k6ypwqfz0qhzcia41m55mp98cf8-xdg-user-dirs-0.17
```
