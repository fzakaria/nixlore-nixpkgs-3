From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.12.1 -> 1.12.2
Date: Wed, 24 Oct 2018 12:30:20 +0000
Message-ID: <49002.c432635504@nixpkgs.nixlore.dev>
In-Reply-To: <49002@nixpkgs.nixlore.dev>
References: <49002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49002#issuecomment-432635504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49002&attempt_id=18767641-54e7-4d17-9eae-b4c576b8cf67)

Attempted: libinput

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vp5mllqx1xykizqx19lcc8qgfgnji8p3-libinput-1.12.2/lib
patching script interpreter paths in /nix/store/vp5mllqx1xykizqx19lcc8qgfgnji8p3-libinput-1.12.2
checking for references to /build in /nix/store/vp5mllqx1xykizqx19lcc8qgfgnji8p3-libinput-1.12.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/ggv42qppxfj3nk72zb77gg6yx6xbsi7f-libinput-1.12.2-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ggv42qppxfj3nk72zb77gg6yx6xbsi7f-libinput-1.12.2-dev/lib
patching script interpreter paths in /nix/store/ggv42qppxfj3nk72zb77gg6yx6xbsi7f-libinput-1.12.2-dev
checking for references to /build in /nix/store/ggv42qppxfj3nk72zb77gg6yx6xbsi7f-libinput-1.12.2-dev...
/nix/store/7jrmnydmfcffdgwk228injnhb33nmhkq-libinput-1.12.2-bin
```
