From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-desktop: 1.21.0 -> 1.20.3
Date: Mon, 19 Nov 2018 10:12:03 +0000
Message-ID: <50695.c439840204@nixpkgs.nixlore.dev>
In-Reply-To: <50695@nixpkgs.nixlore.dev>
References: <50695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50695#issuecomment-439840204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50695&attempt_id=5bb41258-1d09-4d76-8940-1eec536705eb)

Attempted: mate.mate-desktop

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/d9pvv3c2sjzra6f6dvpg1jrfyh06fa16-mate-desktop-1.20.3
shrinking /nix/store/d9pvv3c2sjzra6f6dvpg1jrfyh06fa16-mate-desktop-1.20.3/bin/.mate-color-select-wrapped
shrinking /nix/store/d9pvv3c2sjzra6f6dvpg1jrfyh06fa16-mate-desktop-1.20.3/bin/.mate-about-wrapped
shrinking /nix/store/d9pvv3c2sjzra6f6dvpg1jrfyh06fa16-mate-desktop-1.20.3/lib/libmate-desktop-2.so.17.1.4
gzipping man pages under /nix/store/d9pvv3c2sjzra6f6dvpg1jrfyh06fa16-mate-desktop-1.20.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d9pvv3c2sjzra6f6dvpg1jrfyh06fa16-mate-desktop-1.20.3/lib  /nix/store/d9pvv3c2sjzra6f6dvpg1jrfyh06fa16-mate-desktop-1.20.3/bin
patching script interpreter paths in /nix/store/d9pvv3c2sjzra6f6dvpg1jrfyh06fa16-mate-desktop-1.20.3
checking for references to /build in /nix/store/d9pvv3c2sjzra6f6dvpg1jrfyh06fa16-mate-desktop-1.20.3...
/nix/store/d9pvv3c2sjzra6f6dvpg1jrfyh06fa16-mate-desktop-1.20.3
```
