From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 4.0.0 -> 4.1.0
Date: Fri, 20 Apr 2018 13:02:40 +0000
Message-ID: <39240.c383088744@nixpkgs.nixlore.dev>
In-Reply-To: <39240@nixpkgs.nixlore.dev>
References: <39240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39240#issuecomment-383088744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39240&attempt_id=e29688af-7b6b-4374-82c2-ec5191e2dfbc)

Attempted: flacon

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/filijsyy6hidzavxpbhwh8zlammc7qgr-flacon-4.1.0
shrinking /nix/store/filijsyy6hidzavxpbhwh8zlammc7qgr-flacon-4.1.0/bin/.flacon-wrapped
gzipping man pages under /nix/store/filijsyy6hidzavxpbhwh8zlammc7qgr-flacon-4.1.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/filijsyy6hidzavxpbhwh8zlammc7qgr-flacon-4.1.0/bin
patching script interpreter paths in /nix/store/filijsyy6hidzavxpbhwh8zlammc7qgr-flacon-4.1.0
checking for references to /build in /nix/store/filijsyy6hidzavxpbhwh8zlammc7qgr-flacon-4.1.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/filijsyy6hidzavxpbhwh8zlammc7qgr-flacon-4.1.0
```
