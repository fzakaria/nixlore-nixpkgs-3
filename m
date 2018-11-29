From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.446 -> 0.10.471
Date: Thu, 29 Nov 2018 22:02:32 +0000
Message-ID: <51168.c443010171@nixpkgs.nixlore.dev>
In-Reply-To: <51168@nixpkgs.nixlore.dev>
References: <51168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51168#issuecomment-443010171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51168&attempt_id=7340e480-318a-4f11-86dc-9d7f6b236207)

Attempted: jackett

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/18xmx8qic8bp1y1s57x8rzml9yq0afbg-jackett-0.10.471
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/18xmx8qic8bp1y1s57x8rzml9yq0afbg-jackett-0.10.471/bin
patching script interpreter paths in /nix/store/18xmx8qic8bp1y1s57x8rzml9yq0afbg-jackett-0.10.471
/nix/store/18xmx8qic8bp1y1s57x8rzml9yq0afbg-jackett-0.10.471/share/jackett-0.10.471/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/18xmx8qic8bp1y1s57x8rzml9yq0afbg-jackett-0.10.471...
/nix/store/18xmx8qic8bp1y1s57x8rzml9yq0afbg-jackett-0.10.471
```
