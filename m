From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doclifter: 2.15 -> 2.17
Date: Mon, 26 Feb 2018 04:19:33 +0000
Message-ID: <35611.c368386125@nixpkgs.nixlore.dev>
In-Reply-To: <35611@nixpkgs.nixlore.dev>
References: <35611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35611#issuecomment-368386125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35611&attempt_id=c33eb788-63d7-483e-aa78-3fa606027346)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9wpdy1dir7zrjbx5nmsgy9lb6d2pw3rl-doclifter-2.17
gzipping man pages under /nix/store/9wpdy1dir7zrjbx5nmsgy9lb6d2pw3rl-doclifter-2.17/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9wpdy1dir7zrjbx5nmsgy9lb6d2pw3rl-doclifter-2.17/bin
patching script interpreter paths in /nix/store/9wpdy1dir7zrjbx5nmsgy9lb6d2pw3rl-doclifter-2.17
/nix/store/9wpdy1dir7zrjbx5nmsgy9lb6d2pw3rl-doclifter-2.17/bin/doclifter: interpreter directive changed from "/usr/bin/env python" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python"
/nix/store/9wpdy1dir7zrjbx5nmsgy9lb6d2pw3rl-doclifter-2.17/bin/manlifter: interpreter directive changed from "/usr/bin/python -u" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python -u"
checking for references to /build in /nix/store/9wpdy1dir7zrjbx5nmsgy9lb6d2pw3rl-doclifter-2.17...
/nix/store/9wpdy1dir7zrjbx5nmsgy9lb6d2pw3rl-doclifter-2.17
```
