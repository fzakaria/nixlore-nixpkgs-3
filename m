From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: 1.1.3 -> 1.1.4
Date: Thu, 14 Jun 2018 09:47:40 +0000
Message-ID: <41984.c397237651@nixpkgs.nixlore.dev>
In-Reply-To: <41984@nixpkgs.nixlore.dev>
References: <41984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41984#issuecomment-397237651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41984&attempt_id=e374b70c-1caa-4c6a-b1a5-f8ff8f27c701)

Attempted: nanomsg

Partial log (click to expand)
```
-- Installing: /nix/store/zrwqj7pbw3fk82l9fnc2g2b9bmn7r41p-nanomsg-1.1.4/lib/libnanomsg.5.1.0.dylib
-- Installing: /nix/store/zrwqj7pbw3fk82l9fnc2g2b9bmn7r41p-nanomsg-1.1.4/lib/libnanomsg.5.dylib
-- Installing: /nix/store/zrwqj7pbw3fk82l9fnc2g2b9bmn7r41p-nanomsg-1.1.4/lib/libnanomsg.dylib
-- Installing: /nix/store/zrwqj7pbw3fk82l9fnc2g2b9bmn7r41p-nanomsg-1.1.4/lib/cmake/nanomsg/nanomsg-config.cmake
-- Installing: /nix/store/zrwqj7pbw3fk82l9fnc2g2b9bmn7r41p-nanomsg-1.1.4/lib/cmake/nanomsg/nanomsg-config-release.cmake
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zrwqj7pbw3fk82l9fnc2g2b9bmn7r41p-nanomsg-1.1.4/lib  /nix/store/zrwqj7pbw3fk82l9fnc2g2b9bmn7r41p-nanomsg-1.1.4/bin
patching script interpreter paths in /nix/store/zrwqj7pbw3fk82l9fnc2g2b9bmn7r41p-nanomsg-1.1.4
/nix/store/zrwqj7pbw3fk82l9fnc2g2b9bmn7r41p-nanomsg-1.1.4
```
