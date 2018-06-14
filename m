From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: 1.1.3 -> 1.1.4
Date: Thu, 14 Jun 2018 09:51:37 +0000
Message-ID: <41984.c397238766@nixpkgs.nixlore.dev>
In-Reply-To: <41984@nixpkgs.nixlore.dev>
References: <41984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41984#issuecomment-397238766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41984&attempt_id=761fd522-8811-4586-a5ae-5903bee60537)

Attempted: nanomsg

Partial log (click to expand)
```
-- Installing: /nix/store/4ax1byw418li9yyh5c0sdrjwvcyzm017-nanomsg-1.1.4/lib/cmake/nanomsg/nanomsg-config-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4ax1byw418li9yyh5c0sdrjwvcyzm017-nanomsg-1.1.4
shrinking /nix/store/4ax1byw418li9yyh5c0sdrjwvcyzm017-nanomsg-1.1.4/lib/libnanomsg.so.5.1.0
shrinking /nix/store/4ax1byw418li9yyh5c0sdrjwvcyzm017-nanomsg-1.1.4/bin/nanocat
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ax1byw418li9yyh5c0sdrjwvcyzm017-nanomsg-1.1.4/lib  /nix/store/4ax1byw418li9yyh5c0sdrjwvcyzm017-nanomsg-1.1.4/bin
patching script interpreter paths in /nix/store/4ax1byw418li9yyh5c0sdrjwvcyzm017-nanomsg-1.1.4
checking for references to /build in /nix/store/4ax1byw418li9yyh5c0sdrjwvcyzm017-nanomsg-1.1.4...
/nix/store/4ax1byw418li9yyh5c0sdrjwvcyzm017-nanomsg-1.1.4
```
