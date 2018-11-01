From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Thu, 01 Nov 2018 17:30:10 +0000
Message-ID: <49595.c435119471@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-435119471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49595&attempt_id=a501232c-c066-40db-a110-77dca335749f)

Attempted: circleci-cli

Partial log (click to expand)
```
shrinking /nix/store/6a1h5an17vpa5cjapcv6rh237yhf9yg7-kbd-2.0.4/bin/mapscrn
shrinking /nix/store/6a1h5an17vpa5cjapcv6rh237yhf9yg7-kbd-2.0.4/bin/vlock
gzipping man pages under /nix/store/6a1h5an17vpa5cjapcv6rh237yhf9yg7-kbd-2.0.4/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6a1h5an17vpa5cjapcv6rh237yhf9yg7-kbd-2.0.4/lib  /nix/store/6a1h5an17vpa5cjapcv6rh237yhf9yg7-kbd-2.0.4/bin
patching script interpreter paths in /nix/store/6a1h5an17vpa5cjapcv6rh237yhf9yg7-kbd-2.0.4
/nix/store/6a1h5an17vpa5cjapcv6rh237yhf9yg7-kbd-2.0.4/bin/unicode_stop: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
/nix/store/6a1h5an17vpa5cjapcv6rh237yhf9yg7-kbd-2.0.4/bin/unicode_start: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6a1h5an17vpa5cjapcv6rh237yhf9yg7-kbd-2.0.4...
/nix/store/vy7gm4zkbcjwxgll9pk67g3wrp0i43pb-circleci-cli-0.1.3887-bin
```
