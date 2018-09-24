From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: patch out glibc instead of local fix so headers are usable
Date: Mon, 24 Sep 2018 16:40:29 +0000
Message-ID: <47278.c424042100@nixpkgs.nixlore.dev>
In-Reply-To: <47278@nixpkgs.nixlore.dev>
References: <47278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47278#issuecomment-424042100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47278&attempt_id=ee7cbf26-0953-445b-92a6-b4f37ed30eaa)

Attempted: e2fsprogs

Partial log (click to expand)
```
cannot build derivation '/nix/store/1g636il2c01xwwvd3wf0nmgr3m856qqy-python2.7-setuptools-40.2.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/vmgbchiwxv6psl1lgq1jsn7dbgsas7ad-linux-pam-1.3.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/5bf7dvb1g32a6b36pf79i0i5amparfjw-perl5.28.0-libwww-perl-6.35.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/8bayr8l841y4dyaxwzj2znpfjjfc9z4v-perl5.28.0-XML-Parser-2.44.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4qhw08ni5ifq5hfv1fxh2a9l45pq38ha-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4im8z3fk2lgjvw73fayckwllipyrn56b-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/5zk5lm09rj60xkgzmks5d0dcv48xyb3m-shadow-4.6.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/mxvr07p2k28s0majxsv0hn78zppp9v46-util-linux-2.32.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/w7535g1niasmymhfaq9qxv22cr7dk81z-e2fsprogs-1.44.4.drv': 7 dependencies couldn't be built
error: build of '/nix/store/w7535g1niasmymhfaq9qxv22cr7dk81z-e2fsprogs-1.44.4.drv' failed
```
