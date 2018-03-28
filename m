From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-desktop: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 11:55:34 +0000
Message-ID: <37993.c376860136@nixpkgs.nixlore.dev>
In-Reply-To: <37993@nixpkgs.nixlore.dev>
References: <37993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37993#issuecomment-376860136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37993&attempt_id=d4a704b4-b3ce-4b26-996c-71f28713d5ed)

Attempted: mate.mate-desktop

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0l6qf4ljpxky7hlbk41zl5wrli9z90il-mate-desktop-1.20.1
shrinking /nix/store/0l6qf4ljpxky7hlbk41zl5wrli9z90il-mate-desktop-1.20.1/bin/.mate-about-wrapped
shrinking /nix/store/0l6qf4ljpxky7hlbk41zl5wrli9z90il-mate-desktop-1.20.1/bin/.mate-color-select-wrapped
shrinking /nix/store/0l6qf4ljpxky7hlbk41zl5wrli9z90il-mate-desktop-1.20.1/lib/libmate-desktop-2.so.17.1.4
gzipping man pages under /nix/store/0l6qf4ljpxky7hlbk41zl5wrli9z90il-mate-desktop-1.20.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0l6qf4ljpxky7hlbk41zl5wrli9z90il-mate-desktop-1.20.1/lib  /nix/store/0l6qf4ljpxky7hlbk41zl5wrli9z90il-mate-desktop-1.20.1/bin
patching script interpreter paths in /nix/store/0l6qf4ljpxky7hlbk41zl5wrli9z90il-mate-desktop-1.20.1
checking for references to /tmp/nix-build-mate-desktop-1.20.1.drv-0 in /nix/store/0l6qf4ljpxky7hlbk41zl5wrli9z90il-mate-desktop-1.20.1...
/nix/store/0l6qf4ljpxky7hlbk41zl5wrli9z90il-mate-desktop-1.20.1
```
