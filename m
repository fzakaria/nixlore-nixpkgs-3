From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: fix plugins
Date: Mon, 27 Aug 2018 21:55:02 +0000
Message-ID: <45687.c416381754@nixpkgs.nixlore.dev>
In-Reply-To: <45687@nixpkgs.nixlore.dev>
References: <45687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45687#issuecomment-416381754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45687&attempt_id=b6ddf014-2b46-4c58-a318-9dc35c2f5cf6)

Attempted: navit

Partial log (click to expand)
```
shrinking /nix/store/rbmxzzsqasgh0h2nbvxp0r8ryhbwvik1-navit-0.5.1/lib64/navit/map/libmap_shapefile.so
shrinking /nix/store/rbmxzzsqasgh0h2nbvxp0r8ryhbwvik1-navit-0.5.1/lib64/navit/map/libmap_csv.so
shrinking /nix/store/rbmxzzsqasgh0h2nbvxp0r8ryhbwvik1-navit-0.5.1/lib64/navit/map/libmap_textfile.so
shrinking /nix/store/rbmxzzsqasgh0h2nbvxp0r8ryhbwvik1-navit-0.5.1/lib64/navit/map/libmap_mg.so
gzipping man pages under /nix/store/rbmxzzsqasgh0h2nbvxp0r8ryhbwvik1-navit-0.5.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rbmxzzsqasgh0h2nbvxp0r8ryhbwvik1-navit-0.5.1/lib64  /nix/store/rbmxzzsqasgh0h2nbvxp0r8ryhbwvik1-navit-0.5.1/bin
patching script interpreter paths in /nix/store/rbmxzzsqasgh0h2nbvxp0r8ryhbwvik1-navit-0.5.1
checking for references to /build in /nix/store/rbmxzzsqasgh0h2nbvxp0r8ryhbwvik1-navit-0.5.1...
moving /nix/store/rbmxzzsqasgh0h2nbvxp0r8ryhbwvik1-navit-0.5.1/lib64/* to /nix/store/rbmxzzsqasgh0h2nbvxp0r8ryhbwvik1-navit-0.5.1/lib
```
