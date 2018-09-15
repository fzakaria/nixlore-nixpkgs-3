From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmsxx, kmscube: 2017-10-10 -> 2018-09-10, 2017-03-19 -> 2018-06-17
Date: Sat, 15 Sep 2018 02:29:44 +0000
Message-ID: <46681.c421524447@nixpkgs.nixlore.dev>
In-Reply-To: <46681@nixpkgs.nixlore.dev>
References: <46681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46681#issuecomment-421524447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46681&attempt_id=56c773ed-fd1b-4837-9e53-6dd36ac6e202)

Attempted: kmscube, kmsxx

Partial log (click to expand)
```
shrinking /nix/store/xa7zavyiggbq3iy8gi73lpiww1g5fsrr-kmsxx-2018-09-10/bin/fbtest
shrinking /nix/store/xa7zavyiggbq3iy8gi73lpiww1g5fsrr-kmsxx-2018-09-10/bin/kmsprint
shrinking /nix/store/xa7zavyiggbq3iy8gi73lpiww1g5fsrr-kmsxx-2018-09-10/bin/kmstest
shrinking /nix/store/xa7zavyiggbq3iy8gi73lpiww1g5fsrr-kmsxx-2018-09-10/lib/python2.7/site-packages/pykms/pykms.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xa7zavyiggbq3iy8gi73lpiww1g5fsrr-kmsxx-2018-09-10/lib  /nix/store/xa7zavyiggbq3iy8gi73lpiww1g5fsrr-kmsxx-2018-09-10/bin
patching script interpreter paths in /nix/store/xa7zavyiggbq3iy8gi73lpiww1g5fsrr-kmsxx-2018-09-10
checking for references to /build in /nix/store/xa7zavyiggbq3iy8gi73lpiww1g5fsrr-kmsxx-2018-09-10...
/nix/store/h2m9kc2vahf9pf8bdn4ank29rm0vdkjw-kmscube-2018-06-17
/nix/store/xa7zavyiggbq3iy8gi73lpiww1g5fsrr-kmsxx-2018-09-10
```
