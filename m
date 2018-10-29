From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniflux: init at 2.0.12
Date: Mon, 29 Oct 2018 11:51:56 +0000
Message-ID: <49320.c433882472@nixpkgs.nixlore.dev>
In-Reply-To: <49320@nixpkgs.nixlore.dev>
References: <49320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49320#issuecomment-433882472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49320&attempt_id=9457344c-35f2-4696-a9e0-ae0293fcb713)

Attempted: miniflux

Partial log (click to expand)
```
ok      miniflux.app/template   0.050s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2pygjxsm4rp0s05j7i1d9g39m592ylla-miniflux-2.0.12-bin
shrinking /nix/store/2pygjxsm4rp0s05j7i1d9g39m592ylla-miniflux-2.0.12-bin/bin/miniflux
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2pygjxsm4rp0s05j7i1d9g39m592ylla-miniflux-2.0.12-bin/bin
patching script interpreter paths in /nix/store/2pygjxsm4rp0s05j7i1d9g39m592ylla-miniflux-2.0.12-bin
checking for references to /build in /nix/store/2pygjxsm4rp0s05j7i1d9g39m592ylla-miniflux-2.0.12-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
```
