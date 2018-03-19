From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.utilmacros: 1.19.1 -> 1.19.2
Date: Mon, 19 Mar 2018 02:25:33 +0000
Message-ID: <37342.c374083048@nixpkgs.nixlore.dev>
In-Reply-To: <37342@nixpkgs.nixlore.dev>
References: <37342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37342#issuecomment-374083048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37342&attempt_id=4e111429-7c70-48a9-947b-1c20d1108b2f)

Attempted: xorg.utilmacros

Partial log (click to expand)
```
rm -f /nix/store/5s4cpcxm81qvkwy1chb2na8xc0481pww-util-macros-1.19.2/share/aclocal/xorgversion.m4
make[2]: Leaving directory '/build/util-macros-1.19.2'
make[1]: Leaving directory '/build/util-macros-1.19.2'
propagating requisites
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5s4cpcxm81qvkwy1chb2na8xc0481pww-util-macros-1.19.2
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/5s4cpcxm81qvkwy1chb2na8xc0481pww-util-macros-1.19.2
checking for references to /build in /nix/store/5s4cpcxm81qvkwy1chb2na8xc0481pww-util-macros-1.19.2...
/nix/store/5s4cpcxm81qvkwy1chb2na8xc0481pww-util-macros-1.19.2
```
