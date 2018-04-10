From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpc: 0.29 -> 0.30
Date: Tue, 10 Apr 2018 23:25:45 +0000
Message-ID: <38707.c380278619@nixpkgs.nixlore.dev>
In-Reply-To: <38707@nixpkgs.nixlore.dev>
References: <38707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38707#issuecomment-380278619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38707&attempt_id=ac981c09-a55c-4ba9-b6d7-e2d6b6d4d20d)

Attempted: ncmpc

Partial log (click to expand)
```
Installing /private/tmp/nix-build-ncmpc-0.30.drv-0/source/doc/config.sample to /nix/store/k6h4ki6hp7922kmknbkk2krnzmyhzspc-ncmpc-0.30/share/doc/ncmpc
Installing /private/tmp/nix-build-ncmpc-0.30.drv-0/source/doc/keys.sample to /nix/store/k6h4ki6hp7922kmknbkk2krnzmyhzspc-ncmpc-0.30/share/doc/ncmpc
Installing /private/tmp/nix-build-ncmpc-0.30.drv-0/source/doc/ncmpc.lirc to /nix/store/k6h4ki6hp7922kmknbkk2krnzmyhzspc-ncmpc-0.30/share/doc/ncmpc
Running custom install script '/nix/store/mxrl6zan6h63cwl62bd91bgaghz2d94y-python3-3.6.4/bin/python3.6m /nix/store/pj3lyclnnn6s69f574qnvm6sg7y38mwc-meson-0.44.0/bin/meson --internal gettext install --subdir=po --localedir=share/locale --pkgname=ncmpc'
glibPreFixupPhase
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k6h4ki6hp7922kmknbkk2krnzmyhzspc-ncmpc-0.30/bin
patching script interpreter paths in /nix/store/k6h4ki6hp7922kmknbkk2krnzmyhzspc-ncmpc-0.30
/nix/store/k6h4ki6hp7922kmknbkk2krnzmyhzspc-ncmpc-0.30
```
