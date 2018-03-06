From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: fix pulseaudio references; fix SDL expressions
Date: Tue, 06 Mar 2018 15:51:59 +0000
Message-ID: <36377.c370827347@nixpkgs.nixlore.dev>
In-Reply-To: <36377@nixpkgs.nixlore.dev>
References: <36377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36377#issuecomment-370827347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36377&attempt_id=29a26139-4396-43a5-8531-944ddbdb09d9)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/p26kggyw4s40cn0180i3519d7pfzlsrw-SDL-1.2.15
checking for references to /tmp/nix-build-SDL-1.2.15.drv-0 in /nix/store/p26kggyw4s40cn0180i3519d7pfzlsrw-SDL-1.2.15...
shrinking RPATHs of ELF executables and libraries in /nix/store/fjbkkdfh7ww9xp13saq1fglldr5dimay-SDL-1.2.15-dev
gzipping man pages under /nix/store/fjbkkdfh7ww9xp13saq1fglldr5dimay-SDL-1.2.15-dev/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fjbkkdfh7ww9xp13saq1fglldr5dimay-SDL-1.2.15-dev/lib  /nix/store/fjbkkdfh7ww9xp13saq1fglldr5dimay-SDL-1.2.15-dev/bin 
patching script interpreter paths in /nix/store/fjbkkdfh7ww9xp13saq1fglldr5dimay-SDL-1.2.15-dev
/nix/store/fjbkkdfh7ww9xp13saq1fglldr5dimay-SDL-1.2.15-dev/bin/sdl-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-SDL-1.2.15.drv-0 in /nix/store/fjbkkdfh7ww9xp13saq1fglldr5dimay-SDL-1.2.15-dev...
/nix/store/p26kggyw4s40cn0180i3519d7pfzlsrw-SDL-1.2.15
```
