From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlcplus: 4.11.1 -> 4.11.2
Date: Mon, 23 Apr 2018 17:56:24 +0000
Message-ID: <39376.c383665985@nixpkgs.nixlore.dev>
In-Reply-To: <39376@nixpkgs.nixlore.dev>
References: <39376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39376#issuecomment-383665985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39376&attempt_id=015cafd0-3525-4887-84d1-0c0b9dcbf285)

Attempted: qlcplus

Partial log (click to expand)
```
shrinking /nix/store/915pdnkclhdjmzz1i9hww2mi4z62dsb6-qlcplus-4.11.2/lib/qt-5.10/plugins/qlcplus/audio/libsndfileplugin.so
shrinking /nix/store/915pdnkclhdjmzz1i9hww2mi4z62dsb6-qlcplus-4.11.2/lib/qt-5.10/plugins/qlcplus/audio/libmadplugin.so
gzipping man pages under /nix/store/915pdnkclhdjmzz1i9hww2mi4z62dsb6-qlcplus-4.11.2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/915pdnkclhdjmzz1i9hww2mi4z62dsb6-qlcplus-4.11.2/lib  /nix/store/915pdnkclhdjmzz1i9hww2mi4z62dsb6-qlcplus-4.11.2/bin
patching script interpreter paths in /nix/store/915pdnkclhdjmzz1i9hww2mi4z62dsb6-qlcplus-4.11.2
checking for references to /build in /nix/store/915pdnkclhdjmzz1i9hww2mi4z62dsb6-qlcplus-4.11.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/915pdnkclhdjmzz1i9hww2mi4z62dsb6-qlcplus-4.11.2
```
