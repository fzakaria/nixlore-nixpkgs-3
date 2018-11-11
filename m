From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jxrlib: init at 1.1
Date: Sun, 11 Nov 2018 20:17:13 +0000
Message-ID: <50247.c437701071@nixpkgs.nixlore.dev>
In-Reply-To: <50247@nixpkgs.nixlore.dev>
References: <50247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50247#issuecomment-437701071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50247&attempt_id=8a56cb09-1f71-4e54-859c-de473fc37ed2)

Attempted: jxrlib

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g11qvb3dw9d2z6wl8n18zna6zdfmrkc2-jxrlib-1.1
shrinking /nix/store/g11qvb3dw9d2z6wl8n18zna6zdfmrkc2-jxrlib-1.1/bin/JxrDecApp
shrinking /nix/store/g11qvb3dw9d2z6wl8n18zna6zdfmrkc2-jxrlib-1.1/bin/JxrEncApp
shrinking /nix/store/g11qvb3dw9d2z6wl8n18zna6zdfmrkc2-jxrlib-1.1/lib/libjpegxr.so
shrinking /nix/store/g11qvb3dw9d2z6wl8n18zna6zdfmrkc2-jxrlib-1.1/lib/libjxrglue.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g11qvb3dw9d2z6wl8n18zna6zdfmrkc2-jxrlib-1.1/lib  /nix/store/g11qvb3dw9d2z6wl8n18zna6zdfmrkc2-jxrlib-1.1/bin
patching script interpreter paths in /nix/store/g11qvb3dw9d2z6wl8n18zna6zdfmrkc2-jxrlib-1.1
checking for references to /build in /nix/store/g11qvb3dw9d2z6wl8n18zna6zdfmrkc2-jxrlib-1.1...
/nix/store/g11qvb3dw9d2z6wl8n18zna6zdfmrkc2-jxrlib-1.1
```
