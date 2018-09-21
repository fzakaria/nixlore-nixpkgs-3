From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-menu: 3.3.10 -> 3.4.0
Date: Fri, 21 Sep 2018 00:17:39 +0000
Message-ID: <47084.c423374732@nixpkgs.nixlore.dev>
In-Reply-To: <47084@nixpkgs.nixlore.dev>
References: <47084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47084#issuecomment-423374732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47084&attempt_id=ef4cc16a-e03b-42ff-a371-e8f785b4d0cd)

Attempted: deepin.deepin-menu

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mdiia75qrlvsgzjbnm8rvfaqnkaq7i1c-deepin-menu-3.4.0
shrinking /nix/store/mdiia75qrlvsgzjbnm8rvfaqnkaq7i1c-deepin-menu-3.4.0/bin/deepin-menu
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mdiia75qrlvsgzjbnm8rvfaqnkaq7i1c-deepin-menu-3.4.0/bin
patching script interpreter paths in /nix/store/mdiia75qrlvsgzjbnm8rvfaqnkaq7i1c-deepin-menu-3.4.0
checking for references to /build in /nix/store/mdiia75qrlvsgzjbnm8rvfaqnkaq7i1c-deepin-menu-3.4.0...
postPatchMkspecs
/nix/store/mdiia75qrlvsgzjbnm8rvfaqnkaq7i1c-deepin-menu-3.4.0
```
