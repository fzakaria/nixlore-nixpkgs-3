From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5dxcb-plugin: init at 1.1.11
Date: Mon, 03 Sep 2018 18:18:59 +0000
Message-ID: <45966.c418172677@nixpkgs.nixlore.dev>
In-Reply-To: <45966@nixpkgs.nixlore.dev>
References: <45966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45966#issuecomment-418172677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45966&attempt_id=62212905-4f4d-4b74-8e3b-23e739b2b96d)

Attempted: deepin.qt5dxcb-plugin

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5dvk5g7q5zlgxljmv38lh15zl2dgp7mq-qt5dxcb-plugin-1.1.11
shrinking /nix/store/5dvk5g7q5zlgxljmv38lh15zl2dgp7mq-qt5dxcb-plugin-1.1.11/lib/qt-5.11/plugins/platforms/libdxcb.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5dvk5g7q5zlgxljmv38lh15zl2dgp7mq-qt5dxcb-plugin-1.1.11/lib
patching script interpreter paths in /nix/store/5dvk5g7q5zlgxljmv38lh15zl2dgp7mq-qt5dxcb-plugin-1.1.11
checking for references to /build in /nix/store/5dvk5g7q5zlgxljmv38lh15zl2dgp7mq-qt5dxcb-plugin-1.1.11...
postPatchMkspecs
postPatchMkspecs
/nix/store/5dvk5g7q5zlgxljmv38lh15zl2dgp7mq-qt5dxcb-plugin-1.1.11
```
