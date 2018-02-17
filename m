From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmon: init at 16g
Date: Sat, 17 Feb 2018 10:50:52 +0000
Message-ID: <33285.c366433135@nixpkgs.nixlore.dev>
In-Reply-To: <33285@nixpkgs.nixlore.dev>
References: <33285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33285#issuecomment-366433135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33285&attempt_id=a52d4aa2-d334-4677-b91c-60219ef5fb8c)

Partial log (click to expand)
```
100 15771  100 15771    0     0  10064      0  0:00:01  0:00:01 --:--:-- 10064
100   297  100   297    0     0    127      0  0:00:02  0:00:02 --:--:--   563
100  261k  100  261k    0     0   9694      0  0:00:27  0:00:27 --:--:-- 54484
building '/nix/store/6gqz78hz5bczmb27my9ql7n0zq0d6qq3-nmon-16g.drv'...
/nix/store/2a28ldy8km9z4c2gkxrqp6wgq0p1cjkr-lmon16g.c:578:10: fatal error: 'mntent.h' file not found
#include <mntent.h>
         ^~~~~~~~~~
1 error generated.
builder for '/nix/store/6gqz78hz5bczmb27my9ql7n0zq0d6qq3-nmon-16g.drv' failed with exit code 1
error: build of '/nix/store/6gqz78hz5bczmb27my9ql7n0zq0d6qq3-nmon-16g.drv' failed
```
