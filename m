From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: svn-5576 -> 0.5.1
Date: Wed, 22 Aug 2018 11:43:55 +0000
Message-ID: <45465.c415004105@nixpkgs.nixlore.dev>
In-Reply-To: <45465@nixpkgs.nixlore.dev>
References: <45465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45465#issuecomment-415004105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45465&attempt_id=1a637589-d2d3-413e-861f-32db4069e5be)

Attempted: navit

Partial log (click to expand)
```
[100%] Generating nav_right_2.xpm
[100%] Generating nav_right_2_32.xpm
[100%] Generating nav_straight.xpm
[100%] Generating nav_straight_32.xpm
[100%] Generating trailerpark.xpm
[100%] Generating restroom.xpm
[100%] Built target images
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/swvnlsr55yyi8fd657ald2cxfi35c528-navit-0.5.1.drv' failed with exit code 2
error: build of '/nix/store/swvnlsr55yyi8fd657ald2cxfi35c528-navit-0.5.1.drv' failed
```
