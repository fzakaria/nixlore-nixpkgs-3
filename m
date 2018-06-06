From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: 1.3.0 -> 1.3.1
Date: Wed, 06 Jun 2018 09:12:39 +0000
Message-ID: <41551.c395001374@nixpkgs.nixlore.dev>
In-Reply-To: <41551@nixpkgs.nixlore.dev>
References: <41551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41551#issuecomment-395001374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41551&attempt_id=b85dd21c-cad2-4cfd-ae02-de28f1bed5fa)

Attempted: kdeconnect

Partial log (click to expand)
```
shrinking /nix/store/56g95xigaw2ycqjzrxc59mi89rnk9sli-kdeconnect-1.3.1/lib/qt-5.10/plugins/kdeconnect/kdeconnect_ping.so
shrinking /nix/store/56g95xigaw2ycqjzrxc59mi89rnk9sli-kdeconnect-1.3.1/lib/qt-5.10/plugins/kio_kdeconnect.so
shrinking /nix/store/56g95xigaw2ycqjzrxc59mi89rnk9sli-kdeconnect-1.3.1/lib/qt-5.10/plugins/kcm_kdeconnect.so
shrinking /nix/store/56g95xigaw2ycqjzrxc59mi89rnk9sli-kdeconnect-1.3.1/lib/libkdeconnectcore.so.1.3.1
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/56g95xigaw2ycqjzrxc59mi89rnk9sli-kdeconnect-1.3.1/lib  /nix/store/56g95xigaw2ycqjzrxc59mi89rnk9sli-kdeconnect-1.3.1/bin
patching script interpreter paths in /nix/store/56g95xigaw2ycqjzrxc59mi89rnk9sli-kdeconnect-1.3.1
checking for references to /build in /nix/store/56g95xigaw2ycqjzrxc59mi89rnk9sli-kdeconnect-1.3.1...
postPatchMkspecs
postPatchMkspecs
```
