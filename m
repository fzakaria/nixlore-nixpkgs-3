From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: 0.2.9 -> 0.2.10
Date: Thu, 06 Sep 2018 23:58:00 +0000
Message-ID: <46234.c419278201@nixpkgs.nixlore.dev>
In-Reply-To: <46234@nixpkgs.nixlore.dev>
References: <46234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46234#issuecomment-419278201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46234&attempt_id=1cc7eb07-5e6a-4fca-9ff9-df90b981ca19)

Attempted: neovim-qt

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/68fa0zkgwkw5y60am0wqv1xx4q27cf4c-neovim-qt-0.2.10
shrinking /nix/store/68fa0zkgwkw5y60am0wqv1xx4q27cf4c-neovim-qt-0.2.10/bin/.nvim-qt-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/68fa0zkgwkw5y60am0wqv1xx4q27cf4c-neovim-qt-0.2.10/bin
patching script interpreter paths in /nix/store/68fa0zkgwkw5y60am0wqv1xx4q27cf4c-neovim-qt-0.2.10
checking for references to /build in /nix/store/68fa0zkgwkw5y60am0wqv1xx4q27cf4c-neovim-qt-0.2.10...
postPatchMkspecs
/nix/store/68fa0zkgwkw5y60am0wqv1xx4q27cf4c-neovim-qt-0.2.10
```
