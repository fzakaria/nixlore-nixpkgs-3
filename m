From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: fix CVE-2018-10196
Date: Sun, 23 Sep 2018 18:06:54 +0000
Message-ID: <47229.c423835530@nixpkgs.nixlore.dev>
In-Reply-To: <47229@nixpkgs.nixlore.dev>
References: <47229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47229#issuecomment-423835530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47229&attempt_id=9ca8c85b-f856-4db7-b7d5-2b4408cd6606)

Attempted: graphviz

Partial log (click to expand)
```
cannot build derivation '/nix/store/8ddrllvw09590zxwak6x43wcksn32p3r-cairo-1.15.12.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/mbars76jn4h976a81bwlryyhzjqq6mr2-absolute_gir_path.patch.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/n5z8nigvh2g2chnnyl93s2ka4vhr98k1-harfbuzz-1.8.8.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/g8fidggr77w7kh23z2nsb2ybi9dnj8dr-mesa-noglu-18.1.8.drv': 32 dependencies couldn't be built
cannot build derivation '/nix/store/w39ccryqc4fpkij5l43iyhsck6d7zd1a-gobject-introspection-1.56.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/2babdbf7glsdn1z65hji1z502mv8rfc7-libGL-1.0.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jr9yi34javdmvpfkyl4r8v6l5p6s97q6-libdevil-1.7.8.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/mhbnmf9ai6kcjnjyqw73dq7jd2ykk9ip-pango-1.42.4.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/q1yb0c1pzjg6l3addfwcrqzb9gni2m0g-graphviz-2.40.1.drv': 22 dependencies couldn't be built
error: build of '/nix/store/q1yb0c1pzjg6l3addfwcrqzb9gni2m0g-graphviz-2.40.1.drv' failed
```
