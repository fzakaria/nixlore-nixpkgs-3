From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp3blaster: init at 3.2.6
Date: Wed, 14 Feb 2018 15:38:32 +0000
Message-ID: <34950.c365645547@nixpkgs.nixlore.dev>
In-Reply-To: <34950@nixpkgs.nixlore.dev>
References: <34950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34950#issuecomment-365645547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34950&attempt_id=a0b6d570-27e4-4ddf-b497-a464f08ae33e)

Partial log (click to expand)
```
checking for ncurses/curses.h... yes
checking ncurses.h usability... yes
checking ncurses.h presence... yes
checking for ncurses.h... yes
checking for sdl12-config... no
checking for sdl11-config... no
checking for sdl-config... no
configure: error: no sound output device support found. Install SDL if you don't have an OSS sound driver
builder for '/nix/store/8xf6hxr1iy9gzsl3y01d2rsx4ksihxi3-mp3blaster-3.2.6.drv' failed with exit code 1
error: build of '/nix/store/8xf6hxr1iy9gzsl3y01d2rsx4ksihxi3-mp3blaster-3.2.6.drv' failed
```
