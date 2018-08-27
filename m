From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Mon, 27 Aug 2018 10:20:35 +0000
Message-ID: <45657.c416182578@nixpkgs.nixlore.dev>
In-Reply-To: <45657@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#issuecomment-416182578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45657&attempt_id=02ac05d3-f57b-4bf9-a8a3-c4f9351b6b9d)

Attempted: navit

Partial log (click to expand)
```
shrinking /nix/store/3lhnsjx8si12vndbfnqsnmm3hng8aq5g-navit-0.5.1/lib64/navit/gui/libgui_internal.so
shrinking /nix/store/3lhnsjx8si12vndbfnqsnmm3hng8aq5g-navit-0.5.1/lib64/navit/osd/libosd_core.so
shrinking /nix/store/3lhnsjx8si12vndbfnqsnmm3hng8aq5g-navit-0.5.1/bin/navit
shrinking /nix/store/3lhnsjx8si12vndbfnqsnmm3hng8aq5g-navit-0.5.1/bin/maptool
gzipping man pages under /nix/store/3lhnsjx8si12vndbfnqsnmm3hng8aq5g-navit-0.5.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3lhnsjx8si12vndbfnqsnmm3hng8aq5g-navit-0.5.1/lib64  /nix/store/3lhnsjx8si12vndbfnqsnmm3hng8aq5g-navit-0.5.1/bin
patching script interpreter paths in /nix/store/3lhnsjx8si12vndbfnqsnmm3hng8aq5g-navit-0.5.1
checking for references to /build in /nix/store/3lhnsjx8si12vndbfnqsnmm3hng8aq5g-navit-0.5.1...
moving /nix/store/3lhnsjx8si12vndbfnqsnmm3hng8aq5g-navit-0.5.1/lib64/* to /nix/store/3lhnsjx8si12vndbfnqsnmm3hng8aq5g-navit-0.5.1/lib
```
