From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gtksourceview: fix build on Darwin
Date: Fri, 06 Apr 2018 15:35:36 +0000
Message-ID: <38512.c379291251@nixpkgs.nixlore.dev>
In-Reply-To: <38512@nixpkgs.nixlore.dev>
References: <38512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38512#issuecomment-379291251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38512&attempt_id=02154f75-ea56-4ab1-bd99-f68dc785466d)

Attempted: gnome3.gtksourceview

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pslnxqpgyz8hrpqlzfzb78w4chp35slp-gtksourceview-3.24.6/lib
patching script interpreter paths in /nix/store/pslnxqpgyz8hrpqlzfzb78w4chp35slp-gtksourceview-3.24.6
checking for references to /build in /nix/store/pslnxqpgyz8hrpqlzfzb78w4chp35slp-gtksourceview-3.24.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/px7nqk5hbs3vfri99f2z7k6l39dc8a7m-gtksourceview-3.24.6-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/px7nqk5hbs3vfri99f2z7k6l39dc8a7m-gtksourceview-3.24.6-dev/lib
patching script interpreter paths in /nix/store/px7nqk5hbs3vfri99f2z7k6l39dc8a7m-gtksourceview-3.24.6-dev
checking for references to /build in /nix/store/px7nqk5hbs3vfri99f2z7k6l39dc8a7m-gtksourceview-3.24.6-dev...
/nix/store/pslnxqpgyz8hrpqlzfzb78w4chp35slp-gtksourceview-3.24.6
```
