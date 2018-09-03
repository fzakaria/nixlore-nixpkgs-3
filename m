From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5dxcb-plugin: init at 1.1.11
Date: Mon, 03 Sep 2018 18:18:59 +0000
Message-ID: <45966.c418172680@nixpkgs.nixlore.dev>
In-Reply-To: <45966@nixpkgs.nixlore.dev>
References: <45966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45966#issuecomment-418172680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45966&attempt_id=2204593b-ad2b-42bb-8a3e-982e8d00a6d9)

Attempted: deepin.qt5dxcb-plugin

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bjnnym7wzldj0xizjbpj6f0i3kmnyxri-qt5dxcb-plugin-1.1.11
shrinking /nix/store/bjnnym7wzldj0xizjbpj6f0i3kmnyxri-qt5dxcb-plugin-1.1.11/lib/qt-5.11/plugins/platforms/libdxcb.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bjnnym7wzldj0xizjbpj6f0i3kmnyxri-qt5dxcb-plugin-1.1.11/lib
patching script interpreter paths in /nix/store/bjnnym7wzldj0xizjbpj6f0i3kmnyxri-qt5dxcb-plugin-1.1.11
checking for references to /build in /nix/store/bjnnym7wzldj0xizjbpj6f0i3kmnyxri-qt5dxcb-plugin-1.1.11...
postPatchMkspecs
postPatchMkspecs
/nix/store/bjnnym7wzldj0xizjbpj6f0i3kmnyxri-qt5dxcb-plugin-1.1.11
```
