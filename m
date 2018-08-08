From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpc-qt: 18.03 -> 18.08
Date: Wed, 08 Aug 2018 21:32:08 +0000
Message-ID: <44746.c411559347@nixpkgs.nixlore.dev>
In-Reply-To: <44746@nixpkgs.nixlore.dev>
References: <44746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44746#issuecomment-411559347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44746&attempt_id=5aad8481-b968-4181-a967-92ea5de364b5)

Attempted: mpc-qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a64wgmsy1wxm9sk54ajl20bk8ginrfly-mpc-qt-18.08
shrinking /nix/store/a64wgmsy1wxm9sk54ajl20bk8ginrfly-mpc-qt-18.08/bin/mpc-qt
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a64wgmsy1wxm9sk54ajl20bk8ginrfly-mpc-qt-18.08/bin
patching script interpreter paths in /nix/store/a64wgmsy1wxm9sk54ajl20bk8ginrfly-mpc-qt-18.08
checking for references to /build in /nix/store/a64wgmsy1wxm9sk54ajl20bk8ginrfly-mpc-qt-18.08...
postPatchMkspecs
postPatchMkspecs
/nix/store/a64wgmsy1wxm9sk54ajl20bk8ginrfly-mpc-qt-18.08
```
