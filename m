From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: 1.18.0 -> 1.20.0
Date: Tue, 27 Feb 2018 06:07:46 +0000
Message-ID: <35801.c368758372@nixpkgs.nixlore.dev>
In-Reply-To: <35801@nixpkgs.nixlore.dev>
References: <35801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35801#issuecomment-368758372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35801&attempt_id=5354b442-9055-4ed9-858d-808d6827644e)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/08xqyb1dnds6n53rmi6j46zikc9qxycc-libqmi-1.20.0-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/08xqyb1dnds6n53rmi6j46zikc9qxycc-libqmi-1.20.0-dev/lib
patching script interpreter paths in /nix/store/08xqyb1dnds6n53rmi6j46zikc9qxycc-libqmi-1.20.0-dev
checking for references to /build in /nix/store/08xqyb1dnds6n53rmi6j46zikc9qxycc-libqmi-1.20.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/2hn26mji715ikfig26qwxaxvc1hllcz0-libqmi-1.20.0-devdoc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2hn26mji715ikfig26qwxaxvc1hllcz0-libqmi-1.20.0-devdoc
checking for references to /build in /nix/store/2hn26mji715ikfig26qwxaxvc1hllcz0-libqmi-1.20.0-devdoc...
/nix/store/5wjw6ly5y7hcf102npvrpsf238kfr0fa-libqmi-1.20.0
```
