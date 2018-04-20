From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 1.2.0 -> 1.2.1
Date: Fri, 20 Apr 2018 07:17:58 +0000
Message-ID: <39194.c383005005@nixpkgs.nixlore.dev>
In-Reply-To: <39194@nixpkgs.nixlore.dev>
References: <39194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39194#issuecomment-383005005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39194&attempt_id=508b0a82-1c2f-4479-b49d-30126826bb9f)

Attempted: qmmp

Partial log (click to expand)
```
shrinking /nix/store/hvydwg72g8hb11fa5q18b8kwc85hwixn-qmmp-1.2.1/lib/qmmp/Input/libflac.so
shrinking /nix/store/hvydwg72g8hb11fa5q18b8kwc85hwixn-qmmp-1.2.1/lib/qmmp/Input/libmad.so
shrinking /nix/store/hvydwg72g8hb11fa5q18b8kwc85hwixn-qmmp-1.2.1/lib/libqmmpui.so.1.2.1
shrinking /nix/store/hvydwg72g8hb11fa5q18b8kwc85hwixn-qmmp-1.2.1/lib/libqmmp.so.1.2.1
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hvydwg72g8hb11fa5q18b8kwc85hwixn-qmmp-1.2.1/lib  /nix/store/hvydwg72g8hb11fa5q18b8kwc85hwixn-qmmp-1.2.1/bin
patching script interpreter paths in /nix/store/hvydwg72g8hb11fa5q18b8kwc85hwixn-qmmp-1.2.1
checking for references to /build in /nix/store/hvydwg72g8hb11fa5q18b8kwc85hwixn-qmmp-1.2.1...
postPatchMkspecs
/nix/store/hvydwg72g8hb11fa5q18b8kwc85hwixn-qmmp-1.2.1
```
