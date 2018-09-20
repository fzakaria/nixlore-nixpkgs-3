From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.8.3 -> 0.8.4
Date: Thu, 20 Sep 2018 18:24:01 +0000
Message-ID: <47022.c423284956@nixpkgs.nixlore.dev>
In-Reply-To: <47022@nixpkgs.nixlore.dev>
References: <47022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47022#issuecomment-423284956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47022&attempt_id=41993ea9-298d-467d-ba5d-fc77be60b352)

Attempted: lnav

Partial log (click to expand)
```
make[1]: Leaving directory '/build/lnav-0.8.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9ighryg29nghp6fp44nrazsilgs8nl9f-lnav-0.8.4
shrinking /nix/store/9ighryg29nghp6fp44nrazsilgs8nl9f-lnav-0.8.4/bin/lnav
gzipping man pages under /nix/store/9ighryg29nghp6fp44nrazsilgs8nl9f-lnav-0.8.4/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ighryg29nghp6fp44nrazsilgs8nl9f-lnav-0.8.4/bin
patching script interpreter paths in /nix/store/9ighryg29nghp6fp44nrazsilgs8nl9f-lnav-0.8.4
checking for references to /build in /nix/store/9ighryg29nghp6fp44nrazsilgs8nl9f-lnav-0.8.4...
/nix/store/9ighryg29nghp6fp44nrazsilgs8nl9f-lnav-0.8.4
```
