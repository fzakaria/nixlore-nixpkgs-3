From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorriso: 1.4.8 -> 1.5.0
Date: Thu, 20 Sep 2018 05:17:45 +0000
Message-ID: <46927.c423043078@nixpkgs.nixlore.dev>
In-Reply-To: <46927@nixpkgs.nixlore.dev>
References: <46927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46927#issuecomment-423043078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46927&attempt_id=26858ae5-5334-4245-a7fc-b90ac058381e)

Attempted: xorriso

Partial log (click to expand)
```
make[1]: Leaving directory '/build/xorriso-1.5.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gdx1ssdyfj2hdig4h8wwwi9yg3f1yykc-xorriso-1.5.0
shrinking /nix/store/gdx1ssdyfj2hdig4h8wwwi9yg3f1yykc-xorriso-1.5.0/bin/xorriso
gzipping man pages under /nix/store/gdx1ssdyfj2hdig4h8wwwi9yg3f1yykc-xorriso-1.5.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gdx1ssdyfj2hdig4h8wwwi9yg3f1yykc-xorriso-1.5.0/bin
patching script interpreter paths in /nix/store/gdx1ssdyfj2hdig4h8wwwi9yg3f1yykc-xorriso-1.5.0
checking for references to /build in /nix/store/gdx1ssdyfj2hdig4h8wwwi9yg3f1yykc-xorriso-1.5.0...
/nix/store/gdx1ssdyfj2hdig4h8wwwi9yg3f1yykc-xorriso-1.5.0
```
