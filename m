From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update zdoom package
Date: Mon, 11 May 2015 10:12:56 +0000
Message-ID: <7797.c100846867@nixpkgs.nixlore.dev>
In-Reply-To: <7797@nixpkgs.nixlore.dev>
References: <7797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7797#issuecomment-100846867
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sadly i cant build 2.7.1.
```
/tmp/nix-build-zdoom-2.7.1.drv-0/zdoom-2.7.1-src/src/sdl/hardware.cpp:35:17: fatal error: SDL.h: No such file or directory
#include <SDL.h>
                 ^
compilation terminated.
```
