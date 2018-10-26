From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.bokeh: 0.13.0 -> 1.0.0
Date: Fri, 26 Oct 2018 23:53:42 +0000
Message-ID: <49184.c433571903@nixpkgs.nixlore.dev>
In-Reply-To: <49184@nixpkgs.nixlore.dev>
References: <49184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49184#issuecomment-433571903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49184&attempt_id=3ae50af2-25f0-4f3c-af82-69f7ca0fdb8a)

Attempted: python36Packages.bokeh

Partial log (click to expand)
```
100  835k  100  835k    0     0  2276k      0 --:--:-- --:--:-- --:--:-- 2276k
100 15.3M  100 15.3M    0     0  10.1M      0  0:00:01  0:00:01 --:--:-- 14.6M
copying path '/nix/store/hggg14lq2kwm608n92amrb9g4z07qf3w-python3.6-bkcharts-0.2' from 'https://cache.nixos.org'...
warning: unable to download 'https://cache.nixos.org/nar/14v5wnjh1iim3yzh00xa2wpcka1dpjsv5v975lxkm23lx2xmmbpq.nar.xz': HTTP error 503; retrying in 327 ms
warning: unable to download 'https://cache.nixos.org/nar/14v5wnjh1iim3yzh00xa2wpcka1dpjsv5v975lxkm23lx2xmmbpq.nar.xz': HTTP error 503; retrying in 588 ms
error 7 while decompressing xz file
cannot build derivation '/nix/store/smhrlr5a792adilrps8xb5nvfha5029g-geckodriver-unstable-2018-02-24.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vn6vnrgkhkkh58w1d1f76pwwisi22yxy-python3.6-selenium-3.14.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/85n24nspcd5r7x1wq3iv53vg3mg8hr3g-python3.6-bokeh-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/85n24nspcd5r7x1wq3iv53vg3mg8hr3g-python3.6-bokeh-1.0.0.drv' failed
```
