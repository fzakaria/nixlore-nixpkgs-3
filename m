From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-outline: init at 2017-08-04
Date: Wed, 14 Feb 2018 07:47:37 +0000
Message-ID: <33428.c365522374@nixpkgs.nixlore.dev>
In-Reply-To: <33428@nixpkgs.nixlore.dev>
References: <33428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33428#issuecomment-365522374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33428&attempt_id=a0abbed1-7cd3-4779-9160-34d6f7cd5442)

Partial log (click to expand)
```
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9f4crcdlh98dh0cr6nzk726dyi8nwds4-go-outline-unstable-2017-08-04-bin/bin
patching script interpreter paths in /nix/store/9f4crcdlh98dh0cr6nzk726dyi8nwds4-go-outline-unstable-2017-08-04-bin
checking for references to /build in /nix/store/9f4crcdlh98dh0cr6nzk726dyi8nwds4-go-outline-unstable-2017-08-04-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/wvpjnh7ymlx0qdigzwsrqlj0g8pk3v36-go-outline-unstable-2017-08-04
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/wvpjnh7ymlx0qdigzwsrqlj0g8pk3v36-go-outline-unstable-2017-08-04
checking for references to /build in /nix/store/wvpjnh7ymlx0qdigzwsrqlj0g8pk3v36-go-outline-unstable-2017-08-04...
/nix/store/9f4crcdlh98dh0cr6nzk726dyi8nwds4-go-outline-unstable-2017-08-04-bin
```
