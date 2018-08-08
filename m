From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhull: 2012.1 -> 2016.1
Date: Wed, 08 Aug 2018 23:24:23 +0000
Message-ID: <44773.c411585448@nixpkgs.nixlore.dev>
In-Reply-To: <44773@nixpkgs.nixlore.dev>
References: <44773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44773#issuecomment-411585448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44773&attempt_id=05413baa-a146-4231-aa09-57b83b0178aa)

Attempted: qhull

Partial log (click to expand)
```
-- Installing: /nix/store/318kvw3awvbbh4cz67d7y6v6s4z68lxs-qhull-2016.1/share/doc/qhull/qh-opto.htm
-- Installing: /nix/store/318kvw3awvbbh4cz67d7y6v6s4z68lxs-qhull-2016.1/share/doc/qhull/qh-quick.htm
-- Installing: /nix/store/318kvw3awvbbh4cz67d7y6v6s4z68lxs-qhull-2016.1/share/doc/qhull/qvoron_f.htm
-- Installing: /nix/store/318kvw3awvbbh4cz67d7y6v6s4z68lxs-qhull-2016.1/share/doc/qhull/normal_voronoi_knauss_oesterle.jpg
post-installation fixup
gzipping man pages under /nix/store/318kvw3awvbbh4cz67d7y6v6s4z68lxs-qhull-2016.1/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/318kvw3awvbbh4cz67d7y6v6s4z68lxs-qhull-2016.1/lib  /nix/store/318kvw3awvbbh4cz67d7y6v6s4z68lxs-qhull-2016.1/bin
patching script interpreter paths in /nix/store/318kvw3awvbbh4cz67d7y6v6s4z68lxs-qhull-2016.1
/nix/store/318kvw3awvbbh4cz67d7y6v6s4z68lxs-qhull-2016.1
```
