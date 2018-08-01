From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Wed, 01 Aug 2018 14:17:57 +0000
Message-ID: <43133.c409591031@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-409591031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43133&attempt_id=f558933d-811f-44bd-9001-a4445f7fefc9)

Attempted: gsignond, libgsignon-glib

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/48npf5vnk3zjxkwjakzga1m4dvz85bj8-libgsignon-glib-2.4.1-devdoc
checking for references to /build in /nix/store/48npf5vnk3zjxkwjakzga1m4dvz85bj8-libgsignon-glib-2.4.1-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/6n9dq672fzkipkvnni8rgj49ihzjr5b2-libgsignon-glib-2.4.1-py
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6n9dq672fzkipkvnni8rgj49ihzjr5b2-libgsignon-glib-2.4.1-py/lib
patching script interpreter paths in /nix/store/6n9dq672fzkipkvnni8rgj49ihzjr5b2-libgsignon-glib-2.4.1-py
checking for references to /build in /nix/store/6n9dq672fzkipkvnni8rgj49ihzjr5b2-libgsignon-glib-2.4.1-py...
/nix/store/0b5520k3f2hpj6396db6m93wrxf4si57-gsignond-1.0.7
/nix/store/pnzzwsv10f433mp1ccmkn6ky2m0ykjsl-libgsignon-glib-2.4.1
```
