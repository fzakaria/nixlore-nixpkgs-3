From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.opus: init at 0.8
Date: Fri, 23 Feb 2018 23:54:09 +0000
Message-ID: <35428.c368173050@nixpkgs.nixlore.dev>
In-Reply-To: <35428@nixpkgs.nixlore.dev>
References: <35428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35428#issuecomment-368173050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35428&attempt_id=8306af1f-12c5-42e8-806e-a24b33dbec81)

Partial log (click to expand)
```
adplug/fmopl.c:599:2: note: within this loop
  for (i = 60;i < 76;i++)
  ^~~
make[2]: Leaving directory '/build/deadbeef-0.7.2/plugins/adplug'
make[1]: *** [Makefile:769: all-recursive] Error 1
make[1]: Leaving directory '/build/deadbeef-0.7.2'
make: *** [Makefile:527: all] Error 2
builder for '/nix/store/j98h0ny3yfr908ddzx3ppw1wr4qg32jn-deadbeef-0.7.2.drv' failed with exit code 2
cannot build derivation '/nix/store/wf0gdza28ip1r39n8g8ww619xabdsihh-deadbeef-opus-plugin-0.8.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wf0gdza28ip1r39n8g8ww619xabdsihh-deadbeef-opus-plugin-0.8.drv' failed
```
