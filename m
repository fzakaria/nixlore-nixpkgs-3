From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebglplugin: init at 5.11
Date: Sat, 10 Nov 2018 21:16:41 +0000
Message-ID: <50207.c437621924@nixpkgs.nixlore.dev>
In-Reply-To: <50207@nixpkgs.nixlore.dev>
References: <50207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50207#issuecomment-437621924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50207&attempt_id=7c411003-4cc9-456b-a1f4-194ca1b2ad27)

Attempted: qt5.qtwebglplugin

Partial log (click to expand)
```
checking for references to /build in /nix/store/sgly3ndwx7ddcg368gkxm3xa0l6vv8da-qtwebglplugin-5.11.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/2w2kmxicya2jvkln0zwh8pvalghfyk4h-qtwebglplugin-5.11.1-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2w2kmxicya2jvkln0zwh8pvalghfyk4h-qtwebglplugin-5.11.1-dev/lib
patching script interpreter paths in /nix/store/2w2kmxicya2jvkln0zwh8pvalghfyk4h-qtwebglplugin-5.11.1-dev
checking for references to /build in /nix/store/2w2kmxicya2jvkln0zwh8pvalghfyk4h-qtwebglplugin-5.11.1-dev...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/sgly3ndwx7ddcg368gkxm3xa0l6vv8da-qtwebglplugin-5.11.1
```
