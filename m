From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniflux: init at 2.0.12
Date: Mon, 29 Oct 2018 11:53:30 +0000
Message-ID: <49320.c433882819@nixpkgs.nixlore.dev>
In-Reply-To: <49320@nixpkgs.nixlore.dev>
References: <49320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49320#issuecomment-433882819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49320&attempt_id=052bb232-a085-4a61-8631-b64dbb69e18d)

Attempted: miniflux

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xh31wggh02h4n2fw509g32y438bvgsh4-miniflux-2.0.12-bin
shrinking /nix/store/xh31wggh02h4n2fw509g32y438bvgsh4-miniflux-2.0.12-bin/bin/miniflux
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xh31wggh02h4n2fw509g32y438bvgsh4-miniflux-2.0.12-bin/bin
patching script interpreter paths in /nix/store/xh31wggh02h4n2fw509g32y438bvgsh4-miniflux-2.0.12-bin
checking for references to /build in /nix/store/xh31wggh02h4n2fw509g32y438bvgsh4-miniflux-2.0.12-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/xh31wggh02h4n2fw509g32y438bvgsh4-miniflux-2.0.12-bin
```
