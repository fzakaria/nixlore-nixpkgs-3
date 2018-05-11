From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.1.0 -> 3.1.1
Date: Fri, 11 May 2018 06:51:48 +0000
Message-ID: <40317.c388277268@nixpkgs.nixlore.dev>
In-Reply-To: <40317@nixpkgs.nixlore.dev>
References: <40317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40317#issuecomment-388277268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40317&attempt_id=b7810826-f12a-4ade-80fc-961eaf2ea685)

Attempted: sundials

Partial log (click to expand)
```
-- Installing: /nix/store/f1jnl88fpy74hrvbdbvr8g9qmxahvaha-sundials-3.1.1/share/examples/sunlinsol/pcg/serial/test_sunlinsol.h
-- Installing: /nix/store/f1jnl88fpy74hrvbdbvr8g9qmxahvaha-sundials-3.1.1/share/examples/sunlinsol/pcg/serial/test_sunlinsol.c
-- Installing: /nix/store/f1jnl88fpy74hrvbdbvr8g9qmxahvaha-sundials-3.1.1/share/examples/sunlinsol/pcg/serial/sundials_linearsolver.c
-- Installing: /nix/store/f1jnl88fpy74hrvbdbvr8g9qmxahvaha-sundials-3.1.1/share/examples/sunlinsol/pcg/serial/sundials_nvector.c
-- Installing: /nix/store/f1jnl88fpy74hrvbdbvr8g9qmxahvaha-sundials-3.1.1/share/examples/sunlinsol/pcg/serial/CMakeLists.txt
-- Installing: /nix/store/f1jnl88fpy74hrvbdbvr8g9qmxahvaha-sundials-3.1.1/share/examples/sunlinsol/pcg/serial/Makefile
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1jnl88fpy74hrvbdbvr8g9qmxahvaha-sundials-3.1.1/lib
patching script interpreter paths in /nix/store/f1jnl88fpy74hrvbdbvr8g9qmxahvaha-sundials-3.1.1
```
