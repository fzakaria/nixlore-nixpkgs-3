From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: 0.5.2 -> 0.5.3
Date: Sat, 01 Sep 2018 11:39:31 +0000
Message-ID: <45899.c417853606@nixpkgs.nixlore.dev>
In-Reply-To: <45899@nixpkgs.nixlore.dev>
References: <45899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45899#issuecomment-417853606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45899&attempt_id=93844351-ad45-4ed2-80a4-78e6a12b709f)

Attempted: navit

Partial log (click to expand)
```
shrinking /nix/store/pyhsyncxsdqlryjrg67ykqib5mi7q6qp-navit-0.5.3/lib64/navit/map/libmap_shapefile.so
shrinking /nix/store/pyhsyncxsdqlryjrg67ykqib5mi7q6qp-navit-0.5.3/lib64/navit/map/libmap_csv.so
shrinking /nix/store/pyhsyncxsdqlryjrg67ykqib5mi7q6qp-navit-0.5.3/lib64/navit/map/libmap_textfile.so
shrinking /nix/store/pyhsyncxsdqlryjrg67ykqib5mi7q6qp-navit-0.5.3/lib64/navit/map/libmap_mg.so
gzipping man pages under /nix/store/pyhsyncxsdqlryjrg67ykqib5mi7q6qp-navit-0.5.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pyhsyncxsdqlryjrg67ykqib5mi7q6qp-navit-0.5.3/lib64  /nix/store/pyhsyncxsdqlryjrg67ykqib5mi7q6qp-navit-0.5.3/bin
patching script interpreter paths in /nix/store/pyhsyncxsdqlryjrg67ykqib5mi7q6qp-navit-0.5.3
checking for references to /build in /nix/store/pyhsyncxsdqlryjrg67ykqib5mi7q6qp-navit-0.5.3...
moving /nix/store/pyhsyncxsdqlryjrg67ykqib5mi7q6qp-navit-0.5.3/lib64/* to /nix/store/pyhsyncxsdqlryjrg67ykqib5mi7q6qp-navit-0.5.3/lib
```
