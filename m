From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 0.7.5 -> 0.7.6
Date: Wed, 27 Dec 2017 12:27:50 +0000
Message-ID: <33079.r85665291@nixpkgs.nixlore.dev>
In-Reply-To: <33079@nixpkgs.nixlore.dev>
References: <33079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33079#pullrequestreview-85665291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
        struct itimerspec ts;
               ^
jgmenu.c:1665:6: warning: implicit declaration of function 'timer_settime' [-Wimplicit-function-declaration]
        if (timer_settime(tmr_mouseover, 0, &ts, NULL) == -1)
            ^
jgmenu.c:1665:6: warning: this function declaration is not a prototype [-Wstrict-prototypes]
7 warnings and 7 errors generated.
make: *** [Makefile:42: jgmenu.o] Error 1
builder for ‘/nix/store/09mcipxkcs5l9frxyxlzq26r49lm3br0-jgmenu-0.7.6.drv’ failed with exit code 2
error: build of ‘/nix/store/09mcipxkcs5l9frxyxlzq26r49lm3br0-jgmenu-0.7.6.drv’ failed
```
