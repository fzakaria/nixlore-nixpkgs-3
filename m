From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: svn-5576 -> 0.5.1
Date: Wed, 22 Aug 2018 11:47:21 +0000
Message-ID: <45465.c415004861@nixpkgs.nixlore.dev>
In-Reply-To: <45465@nixpkgs.nixlore.dev>
References: <45465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45465#issuecomment-415004861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45465&attempt_id=2a98afce-1739-4b42-91a9-d77991f0231e)

Attempted: navit

Partial log (click to expand)
```
  To disable the sample map, run cmake with -DSAMPLE_MAP=n .


make[2]: *** [navit/maps/CMakeFiles/sample_map.dir/build.make:70: navit/maps/osm_bbox_11.3,47.9,11.7,48.2.osm.bz2] Error 1
make[1]: *** [CMakeFiles/Makefile2:2236: navit/maps/CMakeFiles/sample_map.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Built target graphics_qt5
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/il6ild78yfjp3wih9wgn97a15c7g9ib8-navit-0.5.1.drv' failed with exit code 2
error: build of '/nix/store/il6ild78yfjp3wih9wgn97a15c7g9ib8-navit-0.5.1.drv' failed
```
