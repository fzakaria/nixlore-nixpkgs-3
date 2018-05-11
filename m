From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dit: 0.4 -> 0.5
Date: Fri, 11 May 2018 19:15:32 +0000
Message-ID: <39505.c388459943@nixpkgs.nixlore.dev>
In-Reply-To: <39505@nixpkgs.nixlore.dev>
References: <39505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39505#issuecomment-388459943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39505&attempt_id=97fb80b7-b68d-45e8-a0c9-cc95451422e7)

Attempted: dit

Partial log (click to expand)
```
checking for unistd.h... yes
checking ncursesw/curses.h usability... yes
checking ncursesw/curses.h presence... yes
checking for ncursesw/curses.h... yes
checking for iconv in -liconv... yes
checking for clock_gettime in -lc... no
checking for clock_gettime in -lrt... no
configure: error: missing libraries:  librt
builder for '/nix/store/1pb98l2w64vkdga629k9hj8nbk7x8j6l-dit-0.5.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/1pb98l2w64vkdga629k9hj8nbk7x8j6l-dit-0.5.drv' failed
```
