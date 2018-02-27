From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menu-cache: 1.0.2 -> 1.1.0
Date: Tue, 27 Feb 2018 15:16:34 +0000
Message-ID: <35869.c368912052@nixpkgs.nixlore.dev>
In-Reply-To: <35869@nixpkgs.nixlore.dev>
References: <35869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35869#issuecomment-368912052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35869&attempt_id=b36e89af-7dcc-44c9-b643-f78f545c4f79)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-menu-cache-1.1.0.drv-0/menu-cache-1.1.0'
make[1]: Leaving directory '/private/tmp/nix-build-menu-cache-1.1.0.drv-0/menu-cache-1.1.0'
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yjqr1q6zy02pbc0a579wmgh7w48vjbkl-menu-cache-1.1.0/lib  /nix/store/yjqr1q6zy02pbc0a579wmgh7w48vjbkl-menu-cache-1.1.0/libexec
patching script interpreter paths in /nix/store/yjqr1q6zy02pbc0a579wmgh7w48vjbkl-menu-cache-1.1.0
/nix/store/yjqr1q6zy02pbc0a579wmgh7w48vjbkl-menu-cache-1.1.0
```
