From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvmi: fix libxenctrl dynamic loading
Date: Tue, 04 Sep 2018 11:22:34 +0000
Message-ID: <45865.c418330917@nixpkgs.nixlore.dev>
In-Reply-To: <45865@nixpkgs.nixlore.dev>
References: <45865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45865#issuecomment-418330917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45865&attempt_id=970f13b8-4cfe-46d7-a8f2-09db0b835b58)

Attempted: libvmi

Partial log (click to expand)
```
shrinking /nix/store/rgjymhisz1mvrhvralr0b96gwwymlfqy-libvmi-0.12.0/lib/libvmi.so.0.0.12
shrinking /nix/store/rgjymhisz1mvrhvralr0b96gwwymlfqy-libvmi-0.12.0/bin/vmi-process-list
shrinking /nix/store/rgjymhisz1mvrhvralr0b96gwwymlfqy-libvmi-0.12.0/bin/vmi-module-list
shrinking /nix/store/rgjymhisz1mvrhvralr0b96gwwymlfqy-libvmi-0.12.0/bin/vmi-win-guid
shrinking /nix/store/rgjymhisz1mvrhvralr0b96gwwymlfqy-libvmi-0.12.0/bin/vmi-dump-memory
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgjymhisz1mvrhvralr0b96gwwymlfqy-libvmi-0.12.0/lib  /nix/store/rgjymhisz1mvrhvralr0b96gwwymlfqy-libvmi-0.12.0/bin
patching script interpreter paths in /nix/store/rgjymhisz1mvrhvralr0b96gwwymlfqy-libvmi-0.12.0
checking for references to /build in /nix/store/rgjymhisz1mvrhvralr0b96gwwymlfqy-libvmi-0.12.0...
/nix/store/rgjymhisz1mvrhvralr0b96gwwymlfqy-libvmi-0.12.0
```
