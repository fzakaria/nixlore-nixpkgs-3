From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.04 -> 13.05
Date: Sun, 29 Jul 2018 21:55:01 +0000
Message-ID: <44112.c408708648@nixpkgs.nixlore.dev>
In-Reply-To: <44112@nixpkgs.nixlore.dev>
References: <44112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44112#issuecomment-408708648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44112&attempt_id=a2772996-6212-49e5-80b0-20d7003aee12)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s16ib0amvqgry09id3sbqj9jwafiwfb8-nextcloud-13.0.5
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s16ib0amvqgry09id3sbqj9jwafiwfb8-nextcloud-13.0.5/lib
patching script interpreter paths in /nix/store/s16ib0amvqgry09id3sbqj9jwafiwfb8-nextcloud-13.0.5
checking for references to /build in /nix/store/s16ib0amvqgry09id3sbqj9jwafiwfb8-nextcloud-13.0.5...
/nix/store/s16ib0amvqgry09id3sbqj9jwafiwfb8-nextcloud-13.0.5
```
